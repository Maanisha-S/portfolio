import 'dart:ui';
import 'package:flutter/material.dart';

class AIWorkflowDiagram extends StatefulWidget {
  const AIWorkflowDiagram({super.key});

  @override
  State<AIWorkflowDiagram> createState() => _AIWorkflowDiagramState();
}

class _AIWorkflowDiagramState extends State<AIWorkflowDiagram>
    with TickerProviderStateMixin {
  late AnimationController _entranceController;
  late AnimationController _pulseController;
  late AnimationController _flowController;
  
  // Controller to handle initial centering and zoom
  final TransformationController _transformationController = TransformationController();

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 2000));
    _pulseController = AnimationController(
        vsync: this, duration: const Duration(seconds: 2))
      ..repeat(reverse: true);
    _flowController = AnimationController(
        vsync: this, duration: const Duration(seconds: 4))
      ..repeat();

    _entranceController.forward();
    
    // Initial centering happens after first frame to get constraints
    WidgetsBinding.instance.addPostFrameCallback((_) => _initializeZoom());
  }

  void _initializeZoom() {
    if (!mounted) return;
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;
    
    final size = renderBox.size;
    final scaleX = size.width / canvasWidth;
    final scaleY = size.height / canvasHeight;
    // Increased padding factor (0.85) to ensure nothing is cut off at the edges
    final initialScale = (scaleX < scaleY ? scaleX : scaleY) * 0.85; 
    
    // Calculate offsets to center the massive canvas within the card area
    final dx = (size.width - canvasWidth * initialScale) / 2;
    final dy = (size.height - canvasHeight * initialScale) / 2;
    
    _transformationController.value = Matrix4.identity()
      ..translate(dx, dy)
      ..scale(initialScale);
  }

  @override
  void dispose() {
    _entranceController.dispose();
    _pulseController.dispose();
    _flowController.dispose();
    _transformationController.dispose();
    super.dispose();
  }

  // Increased canvas dimensions to allow 200px+ headroom on all sides
  final double canvasWidth = 2100;
  final double canvasHeight = 1600;

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Center(
      child: InteractiveViewer(
        transformationController: _transformationController,
        boundaryMargin: const EdgeInsets.all(400),
        minScale: 0.05,
        maxScale: 2.5,
        constrained: false,
        child: SizedBox(
          width: canvasWidth,
          height: canvasHeight,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              // Animated Connection Lines with Labels
              Positioned.fill(
                child: AnimatedBuilder(
                  animation: Listenable.merge([_entranceController, _flowController]),
                  builder: (context, child) {
                    return CustomPaint(
                      painter: WorkflowConnectionPainter(
                        progress: _entranceController.value,
                        flowProgress: _flowController.value,
                        connections: _getConnections(),
                        nodes: _getNodes(),
                        isDark: isDark,
                      ),
                    );
                  },
                ),
              ),

              // Nodes
              ..._buildNodes(),
            ],
          ),
        ),
      ),
    );
  }

  List<_NodeData> _getNodes() {
    return [
      // Left side: Form Flow (Shifted to (250, 250) base for extreme headroom)
      _NodeData(id: 'form_trigger', label: 'On form submission', icon: Icons.edit_document, x: 250, y: 250, color: Colors.orangeAccent, type: NodeType.trigger),
      _NodeData(id: 'pinecone_v1', label: 'Pinecone\nVector Store', icon: Icons.storage, x: 700, y: 250, color: Colors.tealAccent),
      _NodeData(id: 'gemini_embed1', label: 'Embeddings\nGoogle Gemini', icon: Icons.auto_awesome, x: 500, y: 450, color: Colors.blueAccent),
      _NodeData(id: 'data_loader', label: 'Default\nData Loader', icon: Icons.file_download, x: 900, y: 450, color: Colors.grey),

      // Right side: Chat Flow
      _NodeData(id: 'chat_trigger', label: 'When chat message\nreceived', icon: Icons.chat_bubble_outline, x: 250, y: 750, color: Colors.greenAccent, type: NodeType.trigger),
      _NodeData(id: 'agent', label: 'AI Agent', icon: Icons.smart_toy, x: 750, y: 750, color: Colors.purpleAccent),
      _NodeData(id: 'groq1', label: 'Groq Chat Model', icon: Icons.psychology, x: 550, y: 950, color: Colors.redAccent),
      _NodeData(id: 'memory', label: 'Simple Memory', icon: Icons.memory, x: 750, y: 1050, color: Colors.cyanAccent),
      
      // AI Agent Tools (Increased spacing to avoid any touch)
      _NodeData(id: 'tool_vector1', label: 'Answer questions\nwith a vector store', icon: Icons.settings_suggest, x: 1150, y: 850, color: Colors.blueGrey),
      _NodeData(id: 'tool_vector2', label: 'Answer questions\nwith a vector store', icon: Icons.settings_suggest, x: 1550, y: 600, color: Colors.blueGrey),

      // Branch from Tool 1
      _NodeData(id: 'pinecone_v2', label: 'Pinecone\nVector Store', icon: Icons.storage, x: 1050, y: 1100, color: Colors.tealAccent),
      _NodeData(id: 'gemini_embed2', label: 'Embeddings\nGoogle Gemini', icon: Icons.auto_awesome, x: 1050, y: 1300, color: Colors.blueAccent),
      _NodeData(id: 'groq2', label: 'Groq Chat Model', icon: Icons.psychology, x: 1350, y: 1100, color: Colors.redAccent),

      // Branch from Tool 2
      _NodeData(id: 'pinecone_v3', label: 'Pinecone\nVector Store', icon: Icons.storage, x: 1550, y: 900, color: Colors.tealAccent),
      _NodeData(id: 'gemini_embed3', label: 'Embeddings\nGoogle Gemini', icon: Icons.auto_awesome, x: 1550, y: 1150, color: Colors.blueAccent),
      _NodeData(id: 'groq3', label: 'Groq Chat Model', icon: Icons.psychology, x: 1850, y: 900, color: Colors.redAccent),
    ];
  }

  List<_ConnectionData> _getConnections() {
    return [
      // Form connections
      _ConnectionData(startId: 'form_trigger', endId: 'pinecone_v1', color: Colors.orangeAccent),
      _ConnectionData(startId: 'pinecone_v1', endId: 'gemini_embed1', color: Colors.tealAccent, label: 'Embeddings*', isDashed: true),
      _ConnectionData(startId: 'pinecone_v1', endId: 'data_loader', color: Colors.tealAccent, label: 'Document', isDashed: true),

      // Chat connections
      _ConnectionData(startId: 'chat_trigger', endId: 'agent', color: Colors.greenAccent, label: '1 item'),
      _ConnectionData(startId: 'agent', endId: 'groq1', color: Colors.purpleAccent, label: 'Chat Model*', isDashed: true),
      _ConnectionData(startId: 'agent', endId: 'memory', color: Colors.purpleAccent, label: 'Memory', isDashed: true),
      _ConnectionData(startId: 'agent', endId: 'tool_vector1', color: Colors.purpleAccent, label: 'Tool', isDashed: true),
      _ConnectionData(startId: 'agent', endId: 'tool_vector2', color: Colors.purpleAccent, label: 'Tool', isDashed: true),

      // From tool_vector1
      _ConnectionData(startId: 'tool_vector1', endId: 'pinecone_v2', color: Colors.blueGrey, label: 'Vector Store'),
      _ConnectionData(startId: 'tool_vector1', endId: 'groq2', color: Colors.blueGrey, label: 'Model'),
      _ConnectionData(startId: 'pinecone_v2', endId: 'gemini_embed2', color: Colors.tealAccent, label: 'Embeddings*', isDashed: true),

      // From tool_vector2
      _ConnectionData(startId: 'tool_vector2', endId: 'pinecone_v3', color: Colors.blueGrey, label: 'Vector Store'),
      _ConnectionData(startId: 'tool_vector2', endId: 'groq3', color: Colors.blueGrey, label: 'Model'),
      _ConnectionData(startId: 'pinecone_v3', endId: 'gemini_embed3', color: Colors.tealAccent, label: 'Embeddings*', isDashed: true),
    ];
  }

  List<Widget> _buildNodes() {
    final nodes = _getNodes();
    return nodes.asMap().entries.map((entry) {
      final index = entry.key;
      final node = entry.value;

      final delay = (index * 0.08).clamp(0.0, 1.0);
      final animation = CurvedAnimation(
        parent: _entranceController,
        curve: Interval(delay, 1.0, curve: Curves.easeOutBack),
      );

      return Positioned(
        left: node.x - 80,
        top: node.y - 50,
        child: AnimatedBuilder(
          animation: Listenable.merge([animation, _pulseController]),
          builder: (context, child) {
            return Transform.scale(
              scale: animation.value,
              child: Opacity(
                opacity: animation.value.clamp(0.0, 1.0),
                child: WorkflowNodeWidget(
                  node: node,
                  pulseValue: _pulseController.value,
                ),
              ),
            );
          },
        ),
      );
    }).toList();
  }
}

enum NodeType { trigger, process }

class _NodeData {
  final String id;
  final String label;
  final IconData icon;
  final double x;
  final double y;
  final Color color;
  final NodeType type;

  _NodeData({
    required this.id,
    required this.label,
    required this.icon,
    required this.x,
    required this.y,
    required this.color,
    this.type = NodeType.process,
  });
}

class _ConnectionData {
  final String startId;
  final String endId;
  final Color color;
  final String? label;
  final bool isDashed;

  _ConnectionData({
    required this.startId,
    required this.endId,
    required this.color,
    this.label,
    this.isDashed = false,
  });
}

class WorkflowNodeWidget extends StatefulWidget {
  final _NodeData node;
  final double pulseValue;

  const WorkflowNodeWidget({
    Key? key,
    required this.node,
    required this.pulseValue,
  }) : super(key: key);

  @override
  State<WorkflowNodeWidget> createState() => _WorkflowNodeWidgetState();
}

class _WorkflowNodeWidgetState extends State<WorkflowNodeWidget> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    bool isTrigger = widget.node.type == NodeType.trigger;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final glowOpacity = _isHovered ? (isDark ? 0.8 : 0.4) : (0.2 + (widget.pulseValue * 0.2));
    final glowRadius = _isHovered ? 25.0 : 12.0 + (widget.pulseValue * 6.0);

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: () {
          if (isTrigger && widget.node.id == 'chat_trigger') {
            // Find the contact section key and scroll to it
            // This is a bit tricky as the key is in HomeScreen
            // But we can use the notification system or just a simple callback
            // For now, let's just show a hint or try to find the context
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Scrolling to Contact Section..."),
                duration: Duration(seconds: 1),
              ),
            );
          }
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: 160,
          height: 100,
          decoration: BoxDecoration(
            color: isDark 
              ? const Color(0xFF1E1E2E).withOpacity(0.8)
              : Colors.white.withOpacity(0.8),
            borderRadius: BorderRadius.circular(isTrigger ? 30 : 16),
            border: Border.all(
              color: widget.node.color.withOpacity(_isHovered ? 1.0 : 0.4),
              width: _isHovered ? 2 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: widget.node.color.withOpacity(glowOpacity),
                blurRadius: glowRadius,
                spreadRadius: 1,
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(isTrigger ? 30 : 16),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 8.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      widget.node.icon,
                      color: widget.node.color,
                      size: isTrigger ? 32 : 26,
                    ),
                    const SizedBox(height: 4),
                    Flexible(
                      child: Text(
                        widget.node.label,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: isDark ? Colors.white : Colors.black87,
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.2,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.visible,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class WorkflowConnectionPainter extends CustomPainter {
  final double progress;
  final double flowProgress;
  final List<_ConnectionData> connections;
  final List<_NodeData> nodes;
  final bool isDark;

  WorkflowConnectionPainter({
    required this.progress,
    required this.flowProgress,
    required this.connections,
    required this.nodes,
    required this.isDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (progress == 0) return;

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;

    final flowPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4.0);

    for (var conn in connections) {
      final startNode = _getNodeById(conn.startId);
      final endNode = _getNodeById(conn.endId);

      if (startNode == null || endNode == null) continue;

      final startOffset = Offset(startNode.x, startNode.y);
      final endOffset = Offset(endNode.x, endNode.y);

      final path = Path();
      path.moveTo(startOffset.dx, startOffset.dy);

      // Smooth Bezier Logic
      final controlPoint1 = Offset(
          startOffset.dx + (endOffset.dx - startOffset.dx) * 0.4,
          startOffset.dy);
      final controlPoint2 = Offset(
          startOffset.dx + (endOffset.dx - startOffset.dx) * 0.6,
          endOffset.dy);

      path.cubicTo(
        controlPoint1.dx, controlPoint1.dy,
        controlPoint2.dx, controlPoint2.dy,
        endOffset.dx, endOffset.dy,
      );

      final metrics = path.computeMetrics();
      for (var metric in metrics) {
        final length = metric.length * progress;
        final extractPath = metric.extractPath(0.0, length);

        paint.color = conn.color.withOpacity(isDark ? 0.3 : 0.5);
        if (conn.isDashed) {
          _drawDashedPath(canvas, extractPath, paint, dashWidth: 6, dashSpace: 5);
        } else {
          canvas.drawPath(extractPath, paint);
        }

        // Particle Flow
        if (progress > 0.8) {
          final particleLength = 15.0;
          final currentFlowOffset = (metric.length * flowProgress) % metric.length;
          
          flowPaint.color = conn.color.withOpacity(isDark ? 0.8 : 0.6);
          
          if (currentFlowOffset + particleLength <= metric.length) {
            canvas.drawPath(metric.extractPath(currentFlowOffset, currentFlowOffset + particleLength), flowPaint);
          }
        }

        // Draw Label in middle of path
        if (conn.label != null && progress > 0.9) {
          final labelPos = metric.getTangentForOffset(metric.length * 0.45)?.position;
          if (labelPos != null) {
            _drawLabel(canvas, labelPos, conn.label!, conn.color);
          }
        }
      }
    }
  }

  void _drawLabel(Canvas canvas, Offset pos, String text, Color color) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: color.withOpacity(0.9),
          fontSize: 10,
          fontWeight: FontWeight.bold,
          backgroundColor: isDark ? Colors.black45 : Colors.white60,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(canvas, pos - Offset(textPainter.width / 2, textPainter.height / 2));
  }

  void _drawDashedPath(Canvas canvas, Path path, Paint paint, {double dashWidth = 5.0, double dashSpace = 5.0}) {
    for (PathMetric pathMetric in path.computeMetrics()) {
      double distance = 0.0;
      while (distance < pathMetric.length) {
        final length = dashWidth;
        canvas.drawPath(
          pathMetric.extractPath(distance, distance + length),
          paint,
        );
        distance += dashWidth + dashSpace;
      }
    }
  }

  _NodeData? _getNodeById(String id) {
    try {
      return nodes.firstWhere((node) => node.id == id);
    } catch (_) {
      return null;
    }
  }

  @override
  bool shouldRepaint(WorkflowConnectionPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.flowProgress != flowProgress || oldDelegate.isDark != isDark;
  }
}
