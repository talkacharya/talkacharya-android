import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../../../../core/l10n/l10n.dart';

const _side = 512.0;

class AvatarEditorPage extends StatefulWidget {
  const AvatarEditorPage({required this.image, super.key});

  final ui.Image image;

  @override
  State<AvatarEditorPage> createState() => _AvatarEditorPageState();
}

class _AvatarEditorPageState extends State<AvatarEditorPage> {
  var _zoom = 1.0;
  var _turns = 0;
  var _offset = Offset.zero;
  var _brush = 26.0;
  var _erasing = false;
  var _saving = false;
  final _strokes = <_Stroke>[];

  Size get _fittedSize {
    final image = widget.image;
    final scale = _side * _zoom / math.min(image.width, image.height);
    final size = Size(image.width * scale, image.height * scale);
    return _turns.isEven ? size : size.flipped;
  }

  void _clampOffset() {
    final fitted = _fittedSize;
    final x = math.max(0, (fitted.width - _side) / 2);
    final y = math.max(0, (fitted.height - _side) / 2);
    _offset = Offset(
      _offset.dx.clamp(-x, x).toDouble(),
      _offset.dy.clamp(-y, y).toDouble(),
    );
  }

  void _draw(Canvas canvas) {
    final bounds = Offset.zero & const Size.square(_side);
    canvas.saveLayer(bounds, Paint());
    canvas.save();
    canvas.translate(_side / 2 + _offset.dx, _side / 2 + _offset.dy);
    canvas.rotate(_turns * math.pi / 2);
    final image = widget.image;
    final size = _turns.isEven ? _fittedSize : _fittedSize.flipped;
    canvas.drawImageRect(
      image,
      Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()),
      Rect.fromCenter(
        center: Offset.zero,
        width: size.width,
        height: size.height,
      ),
      Paint()..filterQuality = FilterQuality.high,
    );
    canvas.restore();
    for (final stroke in _strokes) {
      final paint = Paint()
        ..blendMode = BlendMode.clear
        ..strokeWidth = stroke.width
        ..strokeCap = StrokeCap.round;
      canvas.drawCircle(stroke.points.first, stroke.width / 2, paint);
      for (var i = 1; i < stroke.points.length; i++) {
        canvas.drawLine(stroke.points[i - 1], stroke.points[i], paint);
      }
    }
    canvas.restore();
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    final recorder = ui.PictureRecorder();
    _draw(Canvas(recorder));
    final picture = recorder.endRecording();
    try {
      final result = await picture.toImage(_side.toInt(), _side.toInt());
      try {
        final png = await result.toByteData(format: ui.ImageByteFormat.png);
        if (png == null) throw StateError('PNG encoding failed.');
        if (mounted) {
          Navigator.of(context).pop<Uint8List>(png.buffer.asUint8List());
        }
      } finally {
        result.dispose();
      }
    } catch (_) {
      if (mounted) {
        setState(() => _saving = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l10n.profilePhotoFailed)),
        );
      }
    } finally {
      picture.dispose();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text(l.avatarEditTitle)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(_erasing ? l.avatarEraseHint : l.avatarCropHint),
          const SizedBox(height: 16),
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: AspectRatio(
                aspectRatio: 1,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final scale = _side / constraints.maxWidth;
                    return GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTapUp: !_erasing || _saving
                          ? null
                          : (details) {
                              setState(
                                () => _strokes.add(
                                  _Stroke(_brush, [
                                    details.localPosition * scale,
                                  ]),
                                ),
                              );
                            },
                      onPanStart: !_erasing || _saving
                          ? null
                          : (details) {
                              setState(
                                () => _strokes.add(
                                  _Stroke(_brush, [
                                    details.localPosition * scale,
                                  ]),
                                ),
                              );
                            },
                      onPanUpdate: _saving
                          ? null
                          : (details) {
                              setState(() {
                                if (_erasing) {
                                  _strokes.lastOrNull?.points.add(
                                    details.localPosition * scale,
                                  );
                                } else {
                                  _offset += details.delta * scale;
                                  _clampOffset();
                                }
                              });
                            },
                      child: ClipOval(
                        child: ColoredBox(
                          color: colors.surfaceContainerHighest,
                          child: CustomPaint(painter: _PreviewPainter(_draw)),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(_erasing ? l.avatarBrushSize : l.avatarZoom),
          Slider(
            value: _erasing ? _brush : _zoom,
            min: _erasing ? 8 : 1,
            max: _erasing ? 100 : 4,
            onChanged: _saving
                ? null
                : (value) => setState(() {
                    if (_erasing) {
                      _brush = value;
                    } else {
                      _zoom = value;
                      _clampOffset();
                    }
                  }),
          ),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (_erasing) ...[
                OutlinedButton.icon(
                  onPressed: _saving || _strokes.isEmpty
                      ? null
                      : () => setState(_strokes.removeLast),
                  icon: const Icon(Icons.undo),
                  label: Text(l.avatarUndo),
                ),
                OutlinedButton(
                  onPressed: _saving
                      ? null
                      : () => setState(() {
                          _strokes.clear();
                          _erasing = false;
                        }),
                  child: Text(l.avatarBackToCrop),
                ),
              ] else ...[
                OutlinedButton.icon(
                  onPressed: _saving
                      ? null
                      : () => setState(() {
                          _turns = (_turns + 1) % 4;
                          _offset = Offset.zero;
                        }),
                  icon: const Icon(Icons.rotate_right),
                  label: Text(l.avatarRotate),
                ),
                OutlinedButton(
                  onPressed: _saving
                      ? null
                      : () => setState(() => _erasing = true),
                  child: Text(l.avatarEraseBackground),
                ),
              ],
            ],
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _saving ? null : _save,
            child: Text(l.commonSave),
          ),
        ],
      ),
    );
  }
}

class _Stroke {
  _Stroke(this.width, this.points);

  final double width;
  final List<Offset> points;
}

class _PreviewPainter extends CustomPainter {
  _PreviewPainter(this.draw);

  final void Function(Canvas) draw;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / _side);
    draw(canvas);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _PreviewPainter oldDelegate) => true;
}
