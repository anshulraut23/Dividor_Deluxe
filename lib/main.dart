// // // // // import 'package:flutter/material.dart';
// // // // // import 'package:flutter/services.dart';
// // // // // import 'dart:math';
// // // // // import 'dart:async';

// // // // // void main() {
// // // // //   runApp(DividerGame());
// // // // // }

// // // // // class DividerGame extends StatelessWidget {
// // // // //   @override
// // // // //   Widget build(BuildContext context) {
// // // // //     return MaterialApp(
// // // // //       title: 'Divider Game',
// // // // //       theme: ThemeData(
// // // // //         primarySwatch: Colors.blue,
// // // // //         fontFamily: 'Arial',
// // // // //       ),
// // // // //       home: GameScreen(),
// // // // //       debugShowCheckedModeBanner: false,
// // // // //     );
// // // // //   }
// // // // // }

// // // // // class GameScreen extends StatefulWidget {
// // // // //   @override
// // // // //   _GameScreenState createState() => _GameScreenState();
// // // // // }

// // // // // class _GameScreenState extends State<GameScreen> with TickerProviderStateMixin {
// // // // //   // Game state
// // // // //   int player1Score = 0;
// // // // //   int player2Score = 0;
// // // // //   bool gameActive = false;
// // // // //   String currentChallenge = '';
// // // // //   String gameStatus = 'Tap START to begin!';
  
// // // // //   // Hand positions and states
// // // // //   Map<int, Offset> player1Hands = {};
// // // // //   Map<int, Offset> player2Hands = {};
  
// // // // //   // Game challenges
// // // // //   List<String> challenges = [
// // // // //     'Place 2 fingers on your side!',
// // // // //     'Make a fist!',
// // // // //     'Place 3 fingers down!',
// // // // //     'Show peace sign!',
// // // // //     'Place 1 finger only!',
// // // // //     'Show thumbs up!',
// // // // //     'Place 4 fingers down!',
// // // // //     'Make rock sign!',
// // // // //   ];
  
// // // // //   // Timer
// // // // //   Timer? gameTimer;
// // // // //   int timeLeft = 0;
  
// // // // //   // Animation controllers
// // // // //   late AnimationController _pulseController;
// // // // //   late Animation<double> _pulseAnimation;
  
// // // // //   @override
// // // // //   void initState() {
// // // // //     super.initState();
// // // // //     _pulseController = AnimationController(
// // // // //       duration: Duration(milliseconds: 1000),
// // // // //       vsync: this,
// // // // //     );
// // // // //     _pulseAnimation = Tween<double>(
// // // // //       begin: 1.0,
// // // // //       end: 1.2,
// // // // //     ).animate(CurvedAnimation(
// // // // //       parent: _pulseController,
// // // // //       curve: Curves.easeInOut,
// // // // //     ));
// // // // //     _pulseController.repeat(reverse: true);
// // // // //   }
  
// // // // //   @override
// // // // //   void dispose() {
// // // // //     _pulseController.dispose();
// // // // //     gameTimer?.cancel();
// // // // //     super.dispose();
// // // // //   }
  
// // // // //   void startGame() {
// // // // //     setState(() {
// // // // //       gameActive = true;
// // // // //       player1Score = 0;
// // // // //       player2Score = 0;
// // // // //       gameStatus = 'Get ready!';
// // // // //     });
    
// // // // //     HapticFeedback.mediumImpact();
// // // // //     nextRound();
// // // // //   }
  
// // // // //   void nextRound() {
// // // // //     if (!gameActive) return;
    
// // // // //     setState(() {
// // // // //       currentChallenge = challenges[Random().nextInt(challenges.length)];
// // // // //       gameStatus = currentChallenge;
// // // // //       timeLeft = 5;
// // // // //       player1Hands.clear();
// // // // //       player2Hands.clear();
// // // // //     });
    
// // // // //     // Start countdown timer
// // // // //     gameTimer?.cancel();
// // // // //     gameTimer = Timer.periodic(Duration(seconds: 1), (timer) {
// // // // //       setState(() {
// // // // //         timeLeft--;
// // // // //       });
      
// // // // //       if (timeLeft <= 0) {
// // // // //         timer.cancel();
// // // // //         evaluateRound();
// // // // //       }
// // // // //     });
// // // // //   }
  
// // // // //   void evaluateRound() {
// // // // //     // Simple scoring based on touch count and position
// // // // //     int p1Points = calculatePoints(player1Hands, true);
// // // // //     int p2Points = calculatePoints(player2Hands, false);
    
// // // // //     setState(() {
// // // // //       if (p1Points > p2Points) {
// // // // //         player1Score++;
// // // // //         gameStatus = 'Player 1 wins this round!';
// // // // //       } else if (p2Points > p1Points) {
// // // // //         player2Score++;
// // // // //         gameStatus = 'Player 2 wins this round!';
// // // // //       } else {
// // // // //         gameStatus = 'Round tied!';
// // // // //       }
// // // // //     });
    
// // // // //     HapticFeedback.lightImpact();
    
// // // // //     // Check for game winner
// // // // //     if (player1Score >= 5) {
// // // // //       endGame('Player 1 Wins the Game!');
// // // // //     } else if (player2Score >= 5) {
// // // // //       endGame('Player 2 Wins the Game!');
// // // // //     } else {
// // // // //       // Next round after delay
// // // // //       Timer(Duration(seconds: 2), () {
// // // // //         if (gameActive) nextRound();
// // // // //       });
// // // // //     }
// // // // //   }
  
// // // // //   int calculatePoints(Map<int, Offset> hands, bool isPlayer1) {
// // // // //     int points = hands.length; // Base points for number of touches
    
// // // // //     // Bonus points for good positioning
// // // // //     double screenHeight = MediaQuery.of(context).size.height;
// // // // //     double playerZone = isPlayer1 ? screenHeight * 0.7 : screenHeight * 0.3;
    
// // // // //     for (Offset pos in hands.values) {
// // // // //       if (isPlayer1 && pos.dy > playerZone) {
// // // // //         points += 2; // Bonus for staying in player zone
// // // // //       } else if (!isPlayer1 && pos.dy < playerZone) {
// // // // //         points += 2;
// // // // //       }
// // // // //     }
    
// // // // //     return points;
// // // // //   }
  
// // // // //   void endGame(String message) {
// // // // //     setState(() {
// // // // //       gameActive = false;
// // // // //       gameStatus = message;
// // // // //     });
// // // // //     gameTimer?.cancel();
// // // // //     HapticFeedback.heavyImpact();
// // // // //   }
  
// // // // //   void resetGame() {
// // // // //     setState(() {
// // // // //       gameActive = false;
// // // // //       player1Score = 0;
// // // // //       player2Score = 0;
// // // // //       gameStatus = 'Tap START to begin!';
// // // // //       currentChallenge = '';
// // // // //       player1Hands.clear();
// // // // //       player2Hands.clear();
// // // // //     });
// // // // //     gameTimer?.cancel();
// // // // //   }
  
// // // // //   @override
// // // // //   Widget build(BuildContext context) {
// // // // //     return Scaffold(
// // // // //       body: Container(
// // // // //         decoration: BoxDecoration(
// // // // //           gradient: LinearGradient(
// // // // //             begin: Alignment.topCenter,
// // // // //             end: Alignment.bottomCenter,
// // // // //             colors: [
// // // // //               Colors.blue.shade400,
// // // // //               Colors.purple.shade400,
// // // // //             ],
// // // // //           ),
// // // // //         ),
// // // // //         child: SafeArea(
// // // // //           child: Column(
// // // // //             children: [
// // // // //               // Header with scores
// // // // //               Container(
// // // // //                 padding: EdgeInsets.all(20),
// // // // //                 child: Row(
// // // // //                   mainAxisAlignment: MainAxisAlignment.spaceAround,
// // // // //                   children: [
// // // // //                     _buildScoreCard('Player 1', player1Score, Colors.red),
// // // // //                     AnimatedBuilder(
// // // // //                       animation: _pulseAnimation,
// // // // //                       builder: (context, child) {
// // // // //                         return Transform.scale(
// // // // //                           scale: gameActive ? _pulseAnimation.value : 1.0,
// // // // //                           child: Container(
// // // // //                             padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
// // // // //                             decoration: BoxDecoration(
// // // // //                               color: Colors.white,
// // // // //                               borderRadius: BorderRadius.circular(25),
// // // // //                               boxShadow: [
// // // // //                                 BoxShadow(
// // // // //                                   color: Colors.black26,
// // // // //                                   blurRadius: 10,
// // // // //                                   offset: Offset(0, 5),
// // // // //                                 ),
// // // // //                               ],
// // // // //                             ),
// // // // //                             child: Text(
// // // // //                               timeLeft > 0 ? '$timeLeft' : 'GO!',
// // // // //                               style: TextStyle(
// // // // //                                 fontSize: 24,
// // // // //                                 fontWeight: FontWeight.bold,
// // // // //                                 color: timeLeft <= 2 ? Colors.red : Colors.black,
// // // // //                               ),
// // // // //                             ),
// // // // //                           ),
// // // // //                         );
// // // // //                       },
// // // // //                     ),
// // // // //                     _buildScoreCard('Player 2', player2Score, Colors.blue),
// // // // //                   ],
// // // // //                 ),
// // // // //               ),
              
// // // // //               // Game status
// // // // //               Container(
// // // // //                 margin: EdgeInsets.symmetric(horizontal: 20),
// // // // //                 padding: EdgeInsets.all(15),
// // // // //                 decoration: BoxDecoration(
// // // // //                   color: Colors.white.withOpacity(0.9),
// // // // //                   borderRadius: BorderRadius.circular(15),
// // // // //                 ),
// // // // //                 child: Text(
// // // // //                   gameStatus,
// // // // //                   style: TextStyle(
// // // // //                     fontSize: 18,
// // // // //                     fontWeight: FontWeight.bold,
// // // // //                     color: Colors.black87,
// // // // //                   ),
// // // // //                   textAlign: TextAlign.center,
// // // // //                 ),
// // // // //               ),
              
// // // // //               // Game area
// // // // //               Expanded(
// // // // //                 child: Container(
// // // // //                   margin: EdgeInsets.all(20),
// // // // //                   decoration: BoxDecoration(
// // // // //                     color: Colors.white.withOpacity(0.1),
// // // // //                     borderRadius: BorderRadius.circular(20),
// // // // //                     border: Border.all(color: Colors.white, width: 2),
// // // // //                   ),
// // // // //                   child: Stack(
// // // // //                     children: [
// // // // //                       // Divider line
// // // // //                       Positioned(
// // // // //                         top: MediaQuery.of(context).size.height * 0.3,
// // // // //                         left: 0,
// // // // //                         right: 0,
// // // // //                         child: Container(
// // // // //                           height: 3,
// // // // //                           color: Colors.white,
// // // // //                         ),
// // // // //                       ),
                      
// // // // //                       // Player zones labels
// // // // //                       Positioned(
// // // // //                         top: 20,
// // // // //                         left: 20,
// // // // //                         child: Text(
// // // // //                           'Player 2 Zone',
// // // // //                           style: TextStyle(
// // // // //                             color: Colors.white,
// // // // //                             fontSize: 16,
// // // // //                             fontWeight: FontWeight.bold,
// // // // //                           ),
// // // // //                         ),
// // // // //                       ),
// // // // //                       Positioned(
// // // // //                         bottom: 20,
// // // // //                         left: 20,
// // // // //                         child: Text(
// // // // //                           'Player 1 Zone',
// // // // //                           style: TextStyle(
// // // // //                             color: Colors.white,
// // // // //                             fontSize: 16,
// // // // //                             fontWeight: FontWeight.bold,
// // // // //                           ),
// // // // //                         ),
// // // // //                       ),
                      
// // // // //                       // Touch detector
// // // // //                       Listener(
// // // // //                         onPointerDown: (event) {
// // // // //                           if (!gameActive || timeLeft <= 0) return;
                          
// // // // //                           bool isPlayer1Zone = event.position.dy > MediaQuery.of(context).size.height * 0.5;
                          
// // // // //                           setState(() {
// // // // //                             if (isPlayer1Zone) {
// // // // //                               player1Hands[event.pointer] = event.position;
// // // // //                             } else {
// // // // //                               player2Hands[event.pointer] = event.position;
// // // // //                             }
// // // // //                           });
// // // // //                         },
// // // // //                         onPointerMove: (event) {
// // // // //                           if (!gameActive || timeLeft <= 0) return;
                          
// // // // //                           bool isPlayer1Zone = event.position.dy > MediaQuery.of(context).size.height * 0.5;
                          
// // // // //                           setState(() {
// // // // //                             if (isPlayer1Zone && player1Hands.containsKey(event.pointer)) {
// // // // //                               player1Hands[event.pointer] = event.position;
// // // // //                             } else if (!isPlayer1Zone && player2Hands.containsKey(event.pointer)) {
// // // // //                               player2Hands[event.pointer] = event.position;
// // // // //                             }
// // // // //                           });
// // // // //                         },
// // // // //                         onPointerUp: (event) {
// // // // //                           setState(() {
// // // // //                             player1Hands.remove(event.pointer);
// // // // //                             player2Hands.remove(event.pointer);
// // // // //                           });
// // // // //                         },
// // // // //                         child: Container(
// // // // //                           width: double.infinity,
// // // // //                           height: double.infinity,
// // // // //                           child: CustomPaint(
// // // // //                             painter: HandPainter(player1Hands, player2Hands),
// // // // //                           ),
// // // // //                         ),
// // // // //                       ),
// // // // //                     ],
// // // // //                   ),
// // // // //                 ),
// // // // //               ),
              
// // // // //               // Control buttons
// // // // //               Padding(
// // // // //                 padding: EdgeInsets.all(20),
// // // // //                 child: Row(
// // // // //                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
// // // // //                   children: [
// // // // //                     _buildButton(
// // // // //                       gameActive ? 'STOP' : 'START',
// // // // //                       gameActive ? resetGame : startGame,
// // // // //                       gameActive ? Colors.red : Colors.green,
// // // // //                     ),
// // // // //                     _buildButton(
// // // // //                       'RESET',
// // // // //                       resetGame,
// // // // //                       Colors.orange,
// // // // //                     ),
// // // // //                   ],
// // // // //                 ),
// // // // //               ),
// // // // //             ],
// // // // //           ),
// // // // //         ),
// // // // //       ),
// // // // //     );
// // // // //   }
  
// // // // //   Widget _buildScoreCard(String player, int score, Color color) {
// // // // //     return Container(
// // // // //       padding: EdgeInsets.all(15),
// // // // //       decoration: BoxDecoration(
// // // // //         color: color,
// // // // //         borderRadius: BorderRadius.circular(15),
// // // // //         boxShadow: [
// // // // //           BoxShadow(
// // // // //             color: Colors.black26,
// // // // //             blurRadius: 8,
// // // // //             offset: Offset(0, 4),
// // // // //           ),
// // // // //         ],
// // // // //       ),
// // // // //       child: Column(
// // // // //         children: [
// // // // //           Text(
// // // // //             player,
// // // // //             style: TextStyle(
// // // // //               color: Colors.white,
// // // // //               fontSize: 16,
// // // // //               fontWeight: FontWeight.bold,
// // // // //             ),
// // // // //           ),
// // // // //           SizedBox(height: 5),
// // // // //           Text(
// // // // //             '$score',
// // // // //             style: TextStyle(
// // // // //               color: Colors.white,
// // // // //               fontSize: 24,
// // // // //               fontWeight: FontWeight.bold,
// // // // //             ),
// // // // //           ),
// // // // //         ],
// // // // //       ),
// // // // //     );
// // // // //   }
  
// // // // //   Widget _buildButton(String text, VoidCallback onPressed, Color color) {
// // // // //     return ElevatedButton(
// // // // //       onPressed: onPressed,
// // // // //       style: ElevatedButton.styleFrom(
// // // // //         backgroundColor: color,
// // // // //         padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
// // // // //         shape: RoundedRectangleBorder(
// // // // //           borderRadius: BorderRadius.circular(25),
// // // // //         ),
// // // // //         elevation: 5,
// // // // //       ),
// // // // //       child: Text(
// // // // //         text,
// // // // //         style: TextStyle(
// // // // //           fontSize: 18,
// // // // //           fontWeight: FontWeight.bold,
// // // // //           color: Colors.white,
// // // // //         ),
// // // // //       ),
// // // // //     );
// // // // //   }
// // // // // }

// // // // // class HandPainter extends CustomPainter {
// // // // //   final Map<int, Offset> player1Hands;
// // // // //   final Map<int, Offset> player2Hands;
  
// // // // //   HandPainter(this.player1Hands, this.player2Hands);
  
// // // // //   @override
// // // // //   void paint(Canvas canvas, Size size) {
// // // // //     // Paint for player 1 hands (red)
// // // // //     Paint p1Paint = Paint()
// // // // //       ..color = Colors.red.withOpacity(0.7)
// // // // //       ..style = PaintingStyle.fill;
    
// // // // //     // Paint for player 2 hands (blue)
// // // // //     Paint p2Paint = Paint()
// // // // //       ..color = Colors.blue.withOpacity(0.7)
// // // // //       ..style = PaintingStyle.fill;
    
// // // // //     // Draw player 1 hand positions
// // // // //     for (Offset position in player1Hands.values) {
// // // // //       canvas.drawCircle(position, 30, p1Paint);
// // // // //       canvas.drawCircle(position, 30, Paint()
// // // // //         ..color = Colors.red
// // // // //         ..style = PaintingStyle.stroke
// // // // //         ..strokeWidth = 3);
// // // // //     }
    
// // // // //     // Draw player 2 hand positions
// // // // //     for (Offset position in player2Hands.values) {
// // // // //       canvas.drawCircle(position, 30, p2Paint);
// // // // //       canvas.drawCircle(position, 30, Paint()
// // // // //         ..color = Colors.blue
// // // // //         ..style = PaintingStyle.stroke
// // // // //         ..strokeWidth = 3);
// // // // //     }
// // // // //   }
  
// // // // //   @override
// // // // //   bool shouldRepaint(CustomPainter oldDelegate) => true;
// // // // // }


// // // // import 'package:flutter/material.dart';
// // // // import 'package:flutter/services.dart';
// // // // import 'dart:math';
// // // // import 'dart:async';

// // // // void main() {
// // // //   runApp(DividerGame());
// // // // }

// // // // class DividerGame extends StatelessWidget {
// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return MaterialApp(
// // // //       title: 'Divider Game',
// // // //       theme: ThemeData(
// // // //         primarySwatch: Colors.blue,
// // // //         fontFamily: 'Arial',
// // // //       ),
// // // //       home: GameScreen(),
// // // //       debugShowCheckedModeBanner: false,
// // // //     );
// // // //   }
// // // // }

// // // // class Particle {
// // // //   Offset position;
// // // //   Offset velocity;
// // // //   Color color;
// // // //   double size;
// // // //   double life;
// // // //   double maxLife;

// // // //   Particle({
// // // //     required this.position,
// // // //     required this.velocity,
// // // //     required this.color,
// // // //     required this.size,
// // // //     required this.life,
// // // //   }) : maxLife = life;

// // // //   void update() {
// // // //     position += velocity;
// // // //     life -= 0.02;
// // // //     velocity *= 0.98; // Friction
// // // //   }

// // // //   bool get isDead => life <= 0;
// // // // }

// // // // class ParticlePainter extends CustomPainter {
// // // //   final List<Particle> particles;

// // // //   ParticlePainter(this.particles);

// // // //   @override
// // // //   void paint(Canvas canvas, Size size) {
// // // //     for (var particle in particles) {
// // // //       Paint paint = Paint()
// // // //         ..color = particle.color.withOpacity(particle.life / particle.maxLife)
// // // //         ..style = PaintingStyle.fill;

// // // //       canvas.drawCircle(particle.position, particle.size, paint);

// // // //       // Add glow effect
// // // //       Paint glowPaint = Paint()
// // // //         ..color =
// // // //             particle.color.withOpacity((particle.life / particle.maxLife) * 0.3)
// // // //         ..style = PaintingStyle.fill
// // // //         ..maskFilter = MaskFilter.blur(BlurStyle.normal, particle.size * 0.5);

// // // //       canvas.drawCircle(particle.position, particle.size * 2, glowPaint);
// // // //     }
// // // //   }

// // // //   @override
// // // //   bool shouldRepaint(CustomPainter oldDelegate) => true;
// // // // }

// // // // class EnhancedHandPainter extends CustomPainter {
// // // //   final Map<int, Offset> player1Hands;
// // // //   final Map<int, Offset> player2Hands;
// // // //   final Map<int, List<Offset>> handTrails;
// // // //   final double animationValue;

// // // //   EnhancedHandPainter(
// // // //       this.player1Hands, this.player2Hands, this.handTrails, this.animationValue);

// // // //   @override
// // // //   void paint(Canvas canvas, Size size) {
// // // //     // Draw hand trails first
// // // //     for (var entry in handTrails.entries) {
// // // //       List<Offset> trail = entry.value;
// // // //       if (trail.length > 1) {
// // // //         Paint trailPaint = Paint()
// // // //           ..color = Colors.white.withOpacity(0.3)
// // // //           ..strokeWidth = 3
// // // //           ..style = PaintingStyle.stroke
// // // //           ..strokeCap = StrokeCap.round;

// // // //         Path trailPath = Path();
// // // //         trailPath.moveTo(trail.first.dx, trail.first.dy);
// // // //         for (int i = 1; i < trail.length; i++) {
// // // //           trailPath.lineTo(trail[i].dx, trail[i].dy);
// // // //         }
// // // //         canvas.drawPath(trailPath, trailPaint);
// // // //       }
// // // //     }

// // // //     // Enhanced paint for player hands
// // // //     Paint p1Paint = Paint()
// // // //       ..shader = RadialGradient(
// // // //         colors: [Colors.red.withOpacity(0.8), Colors.red.withOpacity(0.4)],
// // // //       ).createShader(Rect.fromCircle(center: Offset.zero, radius: 40))
// // // //       ..style = PaintingStyle.fill;

// // // //     Paint p2Paint = Paint()
// // // //       ..shader = RadialGradient(
// // // //         colors: [Colors.blue.withOpacity(0.8), Colors.blue.withOpacity(0.4)],
// // // //       ).createShader(Rect.fromCircle(center: Offset.zero, radius: 40))
// // // //       ..style = PaintingStyle.fill;

// // // //     // Pulsing ring effect
// // // //     Paint ringPaint1 = Paint()
// // // //       ..color = Colors.red.withOpacity(0.3 * animationValue)
// // // //       ..style = PaintingStyle.stroke
// // // //       ..strokeWidth = 4;

// // // //     Paint ringPaint2 = Paint()
// // // //       ..color = Colors.blue.withOpacity(0.3 * animationValue)
// // // //       ..style = PaintingStyle.stroke
// // // //       ..strokeWidth = 4;

// // // //     // Draw player 1 hands with enhanced effects
// // // //     for (Offset position in player1Hands.values) {
// // // //       // Outer glow
// // // //       Paint glowPaint = Paint()
// // // //         ..color = Colors.red.withOpacity(0.2)
// // // //         ..style = PaintingStyle.fill
// // // //         ..maskFilter = MaskFilter.blur(BlurStyle.normal, 15);
// // // //       canvas.drawCircle(position, 50, glowPaint);

// // // //       // Pulsing ring
// // // //       canvas.drawCircle(position, 35 + (animationValue * 10), ringPaint1);

// // // //       // Main hand circle
// // // //       canvas.drawCircle(position, 30, p1Paint);

// // // //       // Inner highlight
// // // //       Paint highlightPaint = Paint()
// // // //         ..color = Colors.white.withOpacity(0.6)
// // // //         ..style = PaintingStyle.fill;
// // // //       canvas.drawCircle(position + Offset(-8, -8), 8, highlightPaint);

// // // //       // Gesture indicator
// // // //       _drawGestureIndicator(canvas, position, Colors.red, player1Hands.length);
// // // //     }

// // // //     // Draw player 2 hands with enhanced effects
// // // //     for (Offset position in player2Hands.values) {
// // // //       // Outer glow
// // // //       Paint glowPaint = Paint()
// // // //         ..color = Colors.blue.withOpacity(0.2)
// // // //         ..style = PaintingStyle.fill
// // // //         ..maskFilter = MaskFilter.blur(BlurStyle.normal, 15);
// // // //       canvas.drawCircle(position, 50, glowPaint);

// // // //       // Pulsing ring
// // // //       canvas.drawCircle(position, 35 + (animationValue * 10), ringPaint2);

// // // //       // Main hand circle
// // // //       canvas.drawCircle(position, 30, p2Paint);

// // // //       // Inner highlight
// // // //       Paint highlightPaint = Paint()
// // // //         ..color = Colors.white.withOpacity(0.6)
// // // //         ..style = PaintingStyle.fill;
// // // //       canvas.drawCircle(position + Offset(-8, -8), 8, highlightPaint);

// // // //       // Gesture indicator
// // // //       _drawGestureIndicator(canvas, position, Colors.blue, player2Hands.length);
// // // //     }

// // // //     // Draw connections between fingers for gesture recognition
// // // //     _drawFingerConnections(canvas, player1Hands.values.toList(), Colors.red);
// // // //     _drawFingerConnections(canvas, player2Hands.values.toList(), Colors.blue);
// // // //   }

// // // //   void _drawGestureIndicator(
// // // //       Canvas canvas, Offset position, Color color, int fingerCount) {
// // // //     // Draw finger count indicator
// // // //     TextPainter textPainter = TextPainter(
// // // //       text: TextSpan(
// // // //         text: '$fingerCount',
// // // //         style: TextStyle(
// // // //           color: Colors.white,
// // // //           fontSize: 16,
// // // //           fontWeight: FontWeight.bold,
// // // //         ),
// // // //       ),
// // // //       textDirection: TextDirection.ltr,
// // // //     );
// // // //     textPainter.layout();
// // // //     textPainter.paint(canvas, position - Offset(8, 8));

// // // //     // Draw emoji indicators based on finger count
// // // //     String emoji = '';
// // // //     switch (fingerCount) {
// // // //       case 1:
// // // //         emoji = '👆';
// // // //         break;
// // // //       case 2:
// // // //         emoji = '✌️';
// // // //         break;
// // // //       case 3:
// // // //         emoji = '🤟';
// // // //         break;
// // // //       case 4:
// // // //         emoji = '🖖';
// // // //         break;
// // // //       case 5:
// // // //         emoji = '🖐️';
// // // //         break;
// // // //       default:
// // // //         emoji = '👋';
// // // //     }

// // // //     TextPainter emojiPainter = TextPainter(
// // // //       text: TextSpan(
// // // //         text: emoji,
// // // //         style: TextStyle(fontSize: 20),
// // // //       ),
// // // //       textDirection: TextDirection.ltr,
// // // //     );
// // // //     emojiPainter.layout();
// // // //     emojiPainter.paint(canvas, position + Offset(25, -35));
// // // //   }

// // // //   void _drawFingerConnections(
// // // //       Canvas canvas, List<Offset> positions, Color color) {
// // // //     if (positions.length < 2) return;

// // // //     Paint connectionPaint = Paint()
// // // //       ..color = color.withOpacity(0.3)
// // // //       ..strokeWidth = 2
// // // //       ..style = PaintingStyle.stroke;

// // // //     // Draw lines between close fingers to show hand shape
// // // //     for (int i = 0; i < positions.length; i++) {
// // // //       for (int j = i + 1; j < positions.length; j++) {
// // // //         double distance = (positions[i] - positions[j]).distance;
// // // //         if (distance < 100) {
// // // //           canvas.drawLine(positions[i], positions[j], connectionPaint);
// // // //         }
// // // //       }
// // // //     }
// // // //   }

// // // //   @override
// // // //   bool shouldRepaint(CustomPainter oldDelegate) => true;
// // // // }

// // // // class HandGesture {
// // // //   final List<Offset> points;
// // // //   final int fingersDetected;
// // // //   final String gestureType;
// // // //   final Color color;
// // // //   final double confidence;

// // // //   HandGesture({
// // // //     required this.points,
// // // //     required this.fingersDetected,
// // // //     required this.gestureType,
// // // //     required this.color,
// // // //     required this.confidence,
// // // //   });
// // // // }

// // // // class GameScreen extends StatefulWidget {
// // // //   @override
// // // //   _GameScreenState createState() => _GameScreenState();
// // // // }

// // // // class _GameScreenState extends State<GameScreen> with TickerProviderStateMixin {
// // // //   int player1Score = 0;
// // // //   int player2Score = 0;
// // // //   bool gameActive = false;
// // // //   String currentChallenge = '';
// // // //   String gameStatus = 'Tap START to begin!';

// // // //   Map<int, Offset> player1Hands = {};
// // // //   Map<int, Offset> player2Hands = {};
// // // //   Map<int, List<Offset>> handTrails = {};

// // // //   List<Particle> particles = [];

// // // //   List<HandGesture> detectedGestures = [];

// // // //   List<Map<String, dynamic>> challenges = [
// // // //     {'text': 'Place 2 fingers on screen!', 'fingers': 2, 'type': 'count'},
// // // //     {'text': 'Make a fist! (1 touch point)', 'fingers': 1, 'type': 'fist'},
// // // //     {'text': 'Place 3 fingers down!', 'fingers': 3, 'type': 'count'},
// // // //     {'text': 'Show peace sign! (2 fingers)', 'fingers': 2, 'type': 'peace'},
// // // //     {'text': 'Single finger only!', 'fingers': 1, 'type': 'point'},
// // // //     {'text': 'High five! (5 fingers)', 'fingers': 5, 'type': 'high_five'},
// // // //     {'text': 'Place 4 fingers down!', 'fingers': 4, 'type': 'count'},
// // // //     {'text': 'Pinch gesture! (2 close points)', 'fingers': 2, 'type': 'pinch'},
// // // //   ];

// // // //   Map<String, dynamic> currentChallengeData = {};

// // // //   Timer? gameTimer;
// // // //   Timer? particleTimer;
// // // //   int timeLeft = 0;

// // // //   late AnimationController _pulseController;
// // // //   late AnimationController _shakeController;
// // // //   late AnimationController _scoreController;
// // // //   late AnimationController _backgroundController;
// // // //   late AnimationController _gestureController;

// // // //   late Animation<double> _pulseAnimation;
// // // //   late Animation<double> _shakeAnimation;
// // // //   late Animation<double> _scoreAnimation;
// // // //   late Animation<Color?> _backgroundAnimation;
// // // //   late Animation<double> _gestureAnimation;

// // // //   bool showWinEffect = false;
// // // //   bool showComboEffect = false;
// // // //   int comboCount = 0;

// // // //   @override
// // // //   void initState() {
// // // //     super.initState();

// // // //     _pulseController = AnimationController(
// // // //       duration: Duration(milliseconds: 800),
// // // //       vsync: this,
// // // //     );
// // // //     _pulseAnimation = Tween<double>(begin: 1.0, end: 1.3).animate(
// // // //         CurvedAnimation(parent: _pulseController, curve: Curves.elasticOut));

// // // //     _shakeController = AnimationController(
// // // //       duration: Duration(milliseconds: 500),
// // // //       vsync: this,
// // // //     );
// // // //     _shakeAnimation = Tween<double>(begin: -10, end: 10).animate(
// // // //         CurvedAnimation(parent: _shakeController, curve: Curves.elasticInOut));

// // // //     _scoreController = AnimationController(
// // // //       duration: Duration(milliseconds: 1000),
// // // //       vsync: this,
// // // //     );
// // // //     _scoreAnimation = Tween<double>(begin: 0, end: 1).animate(
// // // //         CurvedAnimation(parent: _scoreController, curve: Curves.bounceOut));

// // // //     _backgroundController = AnimationController(
// // // //       duration: Duration(seconds: 3),
// // // //       vsync: this,
// // // //     );
// // // //     _backgroundAnimation = ColorTween(
// // // //       begin: Colors.blue.shade400,
// // // //       end: Colors.purple.shade400,
// // // //     ).animate(_backgroundController);

// // // //     _gestureController = AnimationController(
// // // //       duration: Duration(milliseconds: 300),
// // // //       vsync: this,
// // // //     );
// // // //     _gestureAnimation = Tween<double>(begin: 0, end: 1).animate(
// // // //         CurvedAnimation(parent: _gestureController, curve: Curves.elasticOut));

// // // //     _backgroundController.repeat(reverse: true);
// // // //     _pulseController.repeat(reverse: true);

// // // //     particleTimer = Timer.periodic(Duration(milliseconds: 50), (timer) {
// // // //       updateParticles();
// // // //     });
// // // //   }

// // // //   @override
// // // //   void dispose() {
// // // //     _pulseController.dispose();
// // // //     _shakeController.dispose();
// // // //     _scoreController.dispose();
// // // //     _backgroundController.dispose();
// // // //     _gestureController.dispose();
// // // //     gameTimer?.cancel();
// // // //     particleTimer?.cancel();
// // // //     super.dispose();
// // // //   }

// // // //   void updateParticles() {
// // // //     setState(() {
// // // //       particles.removeWhere((p) => p.isDead);
// // // //       for (var particle in particles) {
// // // //         particle.update();
// // // //       }
// // // //     });
// // // //   }

// // // //   void createParticleExplosion(Offset position, Color color, {int count = 20}) {
// // // //     Random random = Random();
// // // //     for (int i = 0; i < count; i++) {
// // // //       double angle = random.nextDouble() * 2 * pi;
// // // //       double speed = random.nextDouble() * 5 + 2;
// // // //       particles.add(Particle(
// // // //         position: position,
// // // //         velocity: Offset(cos(angle) * speed, sin(angle) * speed),
// // // //         color: color.withOpacity(0.8),
// // // //         size: random.nextDouble() * 8 + 4,
// // // //         life: 1.0,
// // // //       ));
// // // //     }
// // // //   }

// // // //   void createTrailEffect(Offset position, Color color) {
// // // //     Random random = Random();
// // // //     for (int i = 0; i < 5; i++) {
// // // //       particles.add(Particle(
// // // //         position: position +
// // // //             Offset(
// // // //               random.nextDouble() * 20 - 10,
// // // //               random.nextDouble() * 20 - 10,
// // // //             ),
// // // //         velocity: Offset(
// // // //           random.nextDouble() * 2 - 1,
// // // //           random.nextDouble() * 2 - 1,
// // // //         ),
// // // //         color: color.withOpacity(0.6),
// // // //         size: random.nextDouble() * 6 + 2,
// // // //         life: 0.5,
// // // //       ));
// // // //     }
// // // //   }

// // // //   HandGesture analyzeGesture(Map<int, Offset> hands, bool isPlayer1) {
// // // //     if (hands.isEmpty) {
// // // //       return HandGesture(
// // // //         points: [],
// // // //         fingersDetected: 0,
// // // //         gestureType: 'none',
// // // //         color: isPlayer1 ? Colors.red : Colors.blue,
// // // //         confidence: 0.0,
// // // //       );
// // // //     }

// // // //     List<Offset> points = hands.values.toList();
// // // //     int fingerCount = points.length;
// // // //     String gestureType = 'unknown';
// // // //     double confidence = 0.8;

// // // //     if (fingerCount == 1) {
// // // //       gestureType = 'point';
// // // //     } else if (fingerCount == 2) {
// // // //       double distance = (points[0] - points[1]).distance;
// // // //       if (distance < 50) {
// // // //         gestureType = 'pinch';
// // // //       } else if (distance > 100) {
// // // //         gestureType = 'peace';
// // // //       } else {
// // // //         gestureType = 'two_finger';
// // // //       }
// // // //     } else if (fingerCount == 5) {
// // // //       gestureType = 'high_five';
// // // //       confidence = 0.9;
// // // //     } else if (fingerCount >= 3) {
// // // //       gestureType = 'multi_finger';
// // // //     }

// // // //     return HandGesture(
// // // //       points: points,
// // // //       fingersDetected: fingerCount,
// // // //       gestureType: gestureType,
// // // //       color: isPlayer1 ? Colors.red : Colors.blue,
// // // //       confidence: confidence,
// // // //     );
// // // //   }

// // // //   void startGame() {
// // // //     setState(() {
// // // //       gameActive = true;
// // // //       player1Score = 0;
// // // //       player2Score = 0;
// // // //       gameStatus = 'Get ready!';
// // // //       comboCount = 0;
// // // //     });

// // // //     HapticFeedback.heavyImpact();
// // // //     _scoreController.forward();

// // // //     createParticleExplosion(
// // // //       Offset(MediaQuery.of(context).size.width / 2,
// // // //           MediaQuery.of(context).size.height / 2),
// // // //       Colors.yellow,
// // // //       count: 50,
// // // //     );

// // // //     Timer(Duration(seconds: 1), () {
// // // //       nextRound();
// // // //     });
// // // //   }

// // // //   void nextRound() {
// // // //     if (!gameActive) return;

// // // //     currentChallengeData = challenges[Random().nextInt(challenges.length)];

// // // //     setState(() {
// // // //       currentChallenge = currentChallengeData['text'];
// // // //       gameStatus = currentChallenge;
// // // //       timeLeft = 5;
// // // //       player1Hands.clear();
// // // //       player2Hands.clear();
// // // //       handTrails.clear();
// // // //       detectedGestures.clear();
// // // //     });

// // // //     _gestureController.forward();

// // // //     HapticFeedback.mediumImpact();

// // // //     gameTimer?.cancel();
// // // //     gameTimer = Timer.periodic(Duration(seconds: 1), (timer) {
// // // //       setState(() {
// // // //         timeLeft--;
// // // //       });

// // // //       if (timeLeft <= 3 && timeLeft > 0) {
// // // //         HapticFeedback.lightImpact();
// // // //         _shakeController.forward().then((_) => _shakeController.reset());
// // // //       }

// // // //       if (timeLeft <= 0) {
// // // //         timer.cancel();
// // // //         evaluateRound();
// // // //       }
// // // //     });
// // // //   }

// // // //   void evaluateRound() {
// // // //     HandGesture p1Gesture = analyzeGesture(player1Hands, true);
// // // //     HandGesture p2Gesture = analyzeGesture(player2Hands, false);

// // // //     int p1Points = calculateGestureScore(p1Gesture, currentChallengeData);
// // // //     int p2Points = calculateGestureScore(p2Gesture, currentChallengeData);

// // // //     for (Offset pos in p1Gesture.points) {
// // // //       createParticleExplosion(pos, Colors.red.withOpacity(0.7), count: 10);
// // // //     }
// // // //     for (Offset pos in p2Gesture.points) {
// // // //       createParticleExplosion(pos, Colors.blue.withOpacity(0.7), count: 10);
// // // //     }

// // // //     setState(() {
// // // //       if (p1Points > p2Points) {
// // // //         player1Score++;
// // // //         gameStatus = 'Player 1 wins this round! 🎉';
// // // //         comboCount = player1Score;
// // // //         createParticleExplosion(
// // // //           Offset(100, MediaQuery.of(context).size.height - 100),
// // // //           Colors.red,
// // // //           count: 30,
// // // //         );
// // // //       } else if (p2Points > p1Points) {
// // // //         player2Score++;
// // // //         gameStatus = 'Player 2 wins this round! 🎉';
// // // //         comboCount = player2Score;
// // // //         createParticleExplosion(
// // // //           Offset(MediaQuery.of(context).size.width - 100, 100),
// // // //           Colors.blue,
// // // //           count: 30,
// // // //         );
// // // //       } else {
// // // //         gameStatus = 'Round tied! 🤝';
// // // //       }
// // // //     });

// // // //     _scoreController.forward().then((_) => _scoreController.reset());
// // // //     HapticFeedback.heavyImpact();

// // // //     if (player1Score >= 5) {
// // // //       endGame('🏆 Player 1 Wins the Game! 🏆');
// // // //     } else if (player2Score >= 5) {
// // // //       endGame('🏆 Player 2 Wins the Game! 🏆');
// // // //     } else {
// // // //       Timer(Duration(seconds: 2), () {
// // // //         if (gameActive) {
// // // //           _gestureController.reset();
// // // //           nextRound();
// // // //         }
// // // //       });
// // // //     }
// // // //   }

// // // //   int calculateGestureScore(HandGesture gesture, Map<String, dynamic> challenge) {
// // // //     if (gesture.fingersDetected == 0) return 0;

// // // //     int baseScore = 0;
// // // //     int bonusScore = 0;

// // // //     // Check finger count accuracy
// // // //     if (gesture.fingersDetected == challenge['fingers']) {
// // // //       baseScore = 10;
// // // //     } else {
// // // //       baseScore = max(
// // // //           0,
// // // //           (10 -
// // // //                   ((gesture.fingersDetected - challenge['fingers']).abs() * 2))
// // // //               .toInt()); // .toInt() fix for type error
// // // //     }

// // // //     // Gesture type bonus
// // // //     if (challenge['type'] == 'count') {
// // // //       bonusScore = gesture.fingersDetected == challenge['fingers'] ? 5 : 0;
// // // //     } else if (challenge['type'] == gesture.gestureType) {
// // // //       bonusScore = 8;
// // // //     } else if (challenge['type'] == 'pinch' && gesture.gestureType == 'pinch') {
// // // //       bonusScore = 10;
// // // //     } else if (challenge['type'] == 'high_five' &&
// // // //         gesture.gestureType == 'high_five') {
// // // //       bonusScore = 12;
// // // //     }

// // // //     // Confidence bonus
// // // //     bonusScore += (gesture.confidence * 5).round();

// // // //     return baseScore + bonusScore;
// // // //   }

// // // //   void endGame(String message) {
// // // //     setState(() {
// // // //       gameActive = false;
// // // //       gameStatus = message;
// // // //       showWinEffect = true;
// // // //     });
// // // //     gameTimer?.cancel();

// // // //     HapticFeedback.heavyImpact();

// // // //     Timer.periodic(Duration(milliseconds: 100), (timer) {
// // // //       if (timer.tick > 20) {
// // // //         timer.cancel();
// // // //         setState(() {
// // // //           showWinEffect = false;
// // // //         });
// // // //         return;
// // // //       }

// // // //       Random random = Random();
// // // //       createParticleExplosion(
// // // //         Offset(
// // // //           random.nextDouble() * MediaQuery.of(context).size.width,
// // // //           random.nextDouble() * MediaQuery.of(context).size.height,
// // // //         ),
// // // //         Color.fromRGBO(
// // // //           random.nextInt(255),
// // // //           random.nextInt(255),
// // // //           random.nextInt(255),
// // // //           1,
// // // //         ),
// // // //         count: 15,
// // // //       );
// // // //     });
// // // //   }

// // // //   void resetGame() {
// // // //     setState(() {
// // // //       gameActive = false;
// // // //       player1Score = 0;
// // // //       player2Score = 0;
// // // //       gameStatus = 'Tap START to begin!';
// // // //       currentChallenge = '';
// // // //       player1Hands.clear();
// // // //       player2Hands.clear();
// // // //       handTrails.clear();
// // // //       detectedGestures.clear();
// // // //       particles.clear();
// // // //       showWinEffect = false;
// // // //       comboCount = 0;
// // // //     });
// // // //     gameTimer?.cancel();
// // // //     _scoreController.reset();
// // // //     _gestureController.reset();
// // // //   }

// // // //   Widget _buildAnimatedScoreCard(String title, int score, Color color) {
// // // //     return AnimatedContainer(
// // // //       duration: Duration(milliseconds: 300),
// // // //       padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
// // // //       decoration: BoxDecoration(
// // // //         color: color.withOpacity(0.9),
// // // //         borderRadius: BorderRadius.circular(15),
// // // //         boxShadow: [
// // // //           BoxShadow(
// // // //             color: color.withOpacity(0.3),
// // // //             blurRadius: 10,
// // // //             spreadRadius: 2,
// // // //           ),
// // // //         ],
// // // //       ),
// // // //       child: Column(
// // // //         children: [
// // // //           Text(
// // // //             title,
// // // //             style: TextStyle(
// // // //               color: Colors.white,
// // // //               fontSize: 16,
// // // //               fontWeight: FontWeight.bold,
// // // //             ),
// // // //           ),
// // // //           SizedBox(height: 5),
// // // //           AnimatedBuilder(
// // // //             animation: _pulseAnimation,
// // // //             builder: (context, child) {
// // // //               return Transform.scale(
// // // //                 scale: _pulseAnimation.value,
// // // //                 child: Text(
// // // //                   '$score',
// // // //                   style: TextStyle(
// // // //                     color: Colors.white,
// // // //                     fontSize: 32,
// // // //                     fontWeight: FontWeight.bold,
// // // //                   ),
// // // //                 ),
// // // //               );
// // // //             },
// // // //           ),
// // // //         ],
// // // //       ),
// // // //     );
// // // //   }

// // // //   Widget _buildAnimatedTimer() {
// // // //     return AnimatedContainer(
// // // //       duration: Duration(milliseconds: 300),
// // // //       padding: EdgeInsets.all(15),
// // // //       decoration: BoxDecoration(
// // // //         color: timeLeft <= 2
// // // //             ? Colors.red.withOpacity(0.9)
// // // //             : Colors.orange.withOpacity(0.9),
// // // //         borderRadius: BorderRadius.circular(50),
// // // //         boxShadow: [
// // // //           BoxShadow(
// // // //             color: (timeLeft <= 2 ? Colors.red : Colors.orange).withOpacity(0.3),
// // // //             blurRadius: 10,
// // // //             spreadRadius: 2,
// // // //           ),
// // // //         ],
// // // //       ),
// // // //       child: Text(
// // // //         gameActive ? '$timeLeft' : '⏱️',
// // // //         style: TextStyle(
// // // //           color: Colors.white,
// // // //           fontSize: 24,
// // // //           fontWeight: FontWeight.bold,
// // // //         ),
// // // //       ),
// // // //     );
// // // //   }

// // // //   @override
// // // //   Widget build(BuildContext context) {
// // // //     return Scaffold(
// // // //       body: AnimatedBuilder(
// // // //         animation: _backgroundAnimation,
// // // //         builder: (context, child) {
// // // //           return Container(
// // // //             decoration: BoxDecoration(
// // // //               gradient: LinearGradient(
// // // //                 begin: Alignment.topLeft,
// // // //                 end: Alignment.bottomRight,
// // // //                 colors: [
// // // //                   _backgroundAnimation.value ?? Colors.blue.shade400,
// // // //                   Colors.purple.shade600,
// // // //                   Colors.pink.shade400,
// // // //                 ],
// // // //                 stops: [0.0, 0.5, 1.0],
// // // //               ),
// // // //             ),
// // // //             child: SafeArea(
// // // //               child: Stack(
// // // //                 children: [
// // // //                   // Animated background particles
// // // //                   CustomPaint(
// // // //                     painter: ParticlePainter(particles),
// // // //                     size: Size.infinite,
// // // //                   ),
// // // //                   Column(
// // // //                     children: [
// // // //                       // Animated header with scores
// // // //                       AnimatedBuilder(
// // // //                         animation: _scoreAnimation,
// // // //                         builder: (context, child) {
// // // //                           return Transform.scale(
// // // //                             scale: 1.0 + (_scoreAnimation.value * 0.1),
// // // //                             child: Container(
// // // //                               padding: EdgeInsets.all(20),
// // // //                               child: Row(
// // // //                                 mainAxisAlignment:
// // // //                                     MainAxisAlignment.spaceAround,
// // // //                                 children: [
// // // //                                   _buildAnimatedScoreCard(
// // // //                                       'Player 1', player1Score, Colors.red),
// // // //                                   _buildAnimatedTimer(),
// // // //                                   _buildAnimatedScoreCard(
// // // //                                       'Player 2', player2Score, Colors.blue),
// // // //                                 ],
// // // //                               ),
// // // //                             ),
// // // //                           );
// // // //                         },
// // // //                       ),

// // // //                       // Combo counter
// // // //                       if (comboCount > 1)
// // // //                         AnimatedContainer(
// // // //                           duration: Duration(milliseconds: 300),
// // // //                           padding: EdgeInsets.symmetric(
// // // //                               horizontal: 20, vertical: 10),
// // // //                           decoration: BoxDecoration(
// // // //                             color: Colors.yellow.withOpacity(0.9),
// // // //                             borderRadius: BorderRadius.circular(20),
// // // //                             boxShadow: [
// // // //                               BoxShadow(
// // // //                                 color: Colors.orange.withOpacity(0.5),
// // // //                                 blurRadius: 10,
// // // //                                 spreadRadius: 2,
// // // //                               ),
// // // //                             ],
// // // //                           ),
// // // //                           child: Text(
// // // //                             '🔥 ${comboCount}x COMBO! 🔥',
// // // //                             style: TextStyle(
// // // //                               fontSize: 18,
// // // //                               fontWeight: FontWeight.bold,
// // // //                               color: Colors.red,
// // // //                             ),
// // // //                           ),
// // // //                         ),

// // // //                       SizedBox(height: 10),

// // // //                       // Animated game status
// // // //                       AnimatedBuilder(
// // // //                         animation: _shakeAnimation,
// // // //                         builder: (context, child) {
// // // //                           return Transform.translate(
// // // //                             offset: Offset(_shakeAnimation.value, 0),
// // // //                             child: Container(
// // // //                               margin: EdgeInsets.symmetric(horizontal: 20),
// // // //                               padding: EdgeInsets.all(15),
// // // //                               decoration: BoxDecoration(
// // // //                                 color: Colors.white.withOpacity(0.95),
// // // //                                 borderRadius: BorderRadius.circular(15),
// // // //                                 boxShadow: [
// // // //                                   BoxShadow(
// // // //                                     color: Colors.black26,
// // // //                                     blurRadius: 10,
// // // //                                     offset: Offset(0, 5),
// // // //                                   ),
// // // //                                 ],
// // // //                               ),
// // // //                               child: Text(
// // // //                                 gameStatus,
// // // //                                 style: TextStyle(
// // // //                                   fontSize: 18,
// // // //                                   fontWeight: FontWeight.bold,
// // // //                                   color: timeLeft <= 2
// // // //                                       ? Colors.red
// // // //                                       : Colors.black87,
// // // //                                 ),
// // // //                                 textAlign: TextAlign.center,
// // // //                               ),
// // // //                             ),
// // // //                           );
// // // //                         },
// // // //                       ),

// // // //                       SizedBox(height: 20),

// // // //                       // Game area with hand detection
// // // //                       Expanded(
// // // //                         child: Container(
// // // //                           margin: EdgeInsets.all(20),
// // // //                           decoration: BoxDecoration(
// // // //                             color: Colors.white.withOpacity(0.1),
// // // //                             borderRadius: BorderRadius.circular(20),
// // // //                             border: Border.all(
// // // //                                 color: Colors.white.withOpacity(0.3), width: 2),
// // // //                           ),
// // // //                           child: Listener(
// // // //                             onPointerDown: (details) {
// // // //                               if (gameActive) {
// // // //                                 int pointerId = details.pointer;
// // // //                                 Offset position = details.localPosition;

// // // //                                 setState(() {
// // // //                                   // Determine which player based on screen position
// // // //                                   if (position.dx <
// // // //                                       MediaQuery.of(context).size.width / 2) {
// // // //                                     player1Hands[pointerId] = position;
// // // //                                     createTrailEffect(position, Colors.red);
// // // //                                   } else {
// // // //                                     player2Hands[pointerId] = position;
// // // //                                     createTrailEffect(position, Colors.blue);
// // // //                                   }

// // // //                                   handTrails[pointerId] = [position];
// // // //                                 });

// // // //                                 HapticFeedback.lightImpact();
// // // //                               }
// // // //                             },
// // // //                             onPointerMove: (details) {
// // // //                               if (gameActive) {
// // // //                                 int pointerId = details.pointer;
// // // //                                 Offset position = details.localPosition;

// // // //                                 setState(() {
// // // //                                   if (player1Hands.containsKey(pointerId)) {
// // // //                                     player1Hands[pointerId] = position;
// // // //                                     createTrailEffect(position, Colors.red);
// // // //                                   } else if (player2Hands
// // // //                                       .containsKey(pointerId)) {
// // // //                                     player2Hands[pointerId] = position;
// // // //                                     createTrailEffect(position, Colors.blue);
// // // //                                   }

// // // //                                   if (handTrails.containsKey(pointerId)) {
// // // //                                     handTrails[pointerId]!.add(position);
// // // //                                     if (handTrails[pointerId]!.length > 10) {
// // // //                                       handTrails[pointerId]!.removeAt(0);
// // // //                                     }
// // // //                                   }
// // // //                                 });
// // // //                               }
// // // //                             },
// // // //                             onPointerUp: (details) {
// // // //                               if (gameActive) {
// // // //                                 int pointerId = details.pointer;
// // // //                                 Offset? position;

// // // //                                 setState(() {
// // // //                                   if (player1Hands.containsKey(pointerId)) {
// // // //                                     position = player1Hands[pointerId];
// // // //                                     player1Hands.remove(pointerId);
// // // //                                   } else if (player2Hands
// // // //                                       .containsKey(pointerId)) {
// // // //                                     position = player2Hands[pointerId];
// // // //                                     player2Hands.remove(pointerId);
// // // //                                   }
// // // //                                   handTrails.remove(pointerId);
// // // //                                 });

// // // //                                 if (position != null) {
// // // //                                   createParticleExplosion(
// // // //                                     position!,
// // // //                                     player1Hands.containsKey(pointerId)
// // // //                                         ? Colors.red
// // // //                                         : Colors.blue,
// // // //                                     count: 8,
// // // //                                   );
// // // //                                 }
// // // //                               }
// // // //                             },
// // // //                             child: CustomPaint(
// // // //                               painter: EnhancedHandPainter(
// // // //                                 player1Hands,
// // // //                                 player2Hands,
// // // //                                 handTrails,
// // // //                                 _pulseAnimation.value,
// // // //                               ),
// // // //                               size: Size.infinite,
// // // //                               child: Container(
// // // //                                 width: double.infinity,
// // // //                                 height: double.infinity,
// // // //                                 child: Stack(
// // // //                                   children: [
// // // //                                     // Player zones indicator
// // // //                                     Positioned(
// // // //                                       left: 20,
// // // //                                       top: 20,
// // // //                                       child: Container(
// // // //                                         padding: EdgeInsets.all(10),
// // // //                                         decoration: BoxDecoration(
// // // //                                           color: Colors.red.withOpacity(0.3),
// // // //                                           borderRadius:
// // // //                                               BorderRadius.circular(10),
// // // //                                         ),
// // // //                                         child: Text(
// // // //                                           'Player 1 Zone',
// // // //                                           style: TextStyle(
// // // //                                             color: Colors.white,
// // // //                                             fontWeight: FontWeight.bold,
// // // //                                           ),
// // // //                                         ),
// // // //                                       ),
// // // //                                     ),
// // // //                                     Positioned(
// // // //                                       right: 20,
// // // //                                       top: 20,
// // // //                                       child: Container(
// // // //                                         padding: EdgeInsets.all(10),
// // // //                                         decoration: BoxDecoration(
// // // //                                           color: Colors.blue.withOpacity(0.3),
// // // //                                           borderRadius:
// // // //                                               BorderRadius.circular(10),
// // // //                                         ),
// // // //                                         child: Text(
// // // //                                           'Player 2 Zone',
// // // //                                           style: TextStyle(
// // // //                                             color: Colors.white,
// // // //                                             fontWeight: FontWeight.bold,
// // // //                                           ),
// // // //                                         ),
// // // //                                       ),
// // // //                                     ),

// // // //                                     // Center divider line
// // // //                                     Positioned(
// // // //                                       left:
// // // //                                           MediaQuery.of(context).size.width / 2 -
// // // //                                               21,
// // // //                                       top: 0,
// // // //                                       bottom: 0,
// // // //                                       child: Container(
// // // //                                         width: 2,
// // // //                                         decoration: BoxDecoration(
// // // //                                           gradient: LinearGradient(
// // // //                                             colors: [
// // // //                                               Colors.white.withOpacity(0.1),
// // // //                                               Colors.white.withOpacity(0.5),
// // // //                                               Colors.white.withOpacity(0.1),
// // // //                                             ],
// // // //                                           ),
// // // //                                         ),
// // // //                                       ),
// // // //                                     ),

// // // //                                     // Gesture feedback overlay
// // // //                                     if (gameActive &&
// // // //                                         currentChallengeData.isNotEmpty)
// // // //                                       Center(
// // // //                                         child: AnimatedBuilder(
// // // //                                           animation: _gestureAnimation,
// // // //                                           builder: (context, child) {
// // // //                                             return Transform.scale(
// // // //                                               scale: _gestureAnimation.value,
// // // //                                               child: Container(
// // // //                                                 padding: EdgeInsets.all(20),
// // // //                                                 decoration: BoxDecoration(
// // // //                                                   color: Colors.black
// // // //                                                       .withOpacity(0.7),
// // // //                                                   borderRadius:
// // // //                                                       BorderRadius.circular(15),
// // // //                                                 ),
// // // //                                                 child: Column(
// // // //                                                   mainAxisSize:
// // // //                                                       MainAxisSize.min,
// // // //                                                   children: [
// // // //                                                     Icon(
// // // //                                                       _getGestureIcon(
// // // //                                                           currentChallengeData[
// // // //                                                               'type']),
// // // //                                                       color: Colors.white,
// // // //                                                       size: 40,
// // // //                                                     ),
// // // //                                                     SizedBox(height: 10),
// // // //                                                     Text(
// // // //                                                       'Target: ${currentChallengeData['fingers']} fingers',
// // // //                                                       style: TextStyle(
// // // //                                                         color: Colors.white,
// // // //                                                         fontSize: 16,
// // // //                                                         fontWeight:
// // // //                                                             FontWeight.bold,
// // // //                                                       ),
// // // //                                                     ),
// // // //                                                   ],
// // // //                                                 ),
// // // //                                               ),
// // // //                                             );
// // // //                                           },
// // // //                                         ),
// // // //                                       ),
// // // //                                   ],
// // // //                                 ),
// // // //                               ),
// // // //                             ),
// // // //                           ),
// // // //                         ),
// // // //                       ),

// // // //                       // Control buttons
// // // //                       Container(
// // // //                         padding: EdgeInsets.all(20),
// // // //                         child: Row(
// // // //                           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
// // // //                           children: [
// // // //                             // Start/Stop button
// // // //                             AnimatedContainer(
// // // //                               duration: Duration(milliseconds: 300),
// // // //                               child: ElevatedButton(
// // // //                                 onPressed: gameActive ? null : startGame,
// // // //                                 style: ElevatedButton.styleFrom(
// // // //                                   backgroundColor: Colors.green,
// // // //                                   foregroundColor: Colors.white,
// // // //                                   padding: EdgeInsets.symmetric(
// // // //                                       horizontal: 30, vertical: 15),
// // // //                                   shape: RoundedRectangleBorder(
// // // //                                     borderRadius: BorderRadius.circular(25),
// // // //                                   ),
// // // //                                   elevation: 8,
// // // //                                 ),
// // // //                                 child: Row(
// // // //                                   mainAxisSize: MainAxisSize.min,
// // // //                                   children: [
// // // //                                     Icon(Icons.play_arrow, size: 24),
// // // //                                     SizedBox(width: 8),
// // // //                                     Text(
// // // //                                       'START',
// // // //                                       style: TextStyle(
// // // //                                         fontSize: 18,
// // // //                                         fontWeight: FontWeight.bold,
// // // //                                       ),
// // // //                                     ),
// // // //                                   ],
// // // //                                 ),
// // // //                               ),
// // // //                             ),

// // // //                             // Reset button
// // // //                             AnimatedContainer(
// // // //                               duration: Duration(milliseconds: 300),
// // // //                               child: ElevatedButton(
// // // //                                 onPressed: resetGame,
// // // //                                 style: ElevatedButton.styleFrom(
// // // //                                   backgroundColor: Colors.orange,
// // // //                                   foregroundColor: Colors.white,
// // // //                                   padding: EdgeInsets.symmetric(
// // // //                                       horizontal: 30, vertical: 15),
// // // //                                   shape: RoundedRectangleBorder(
// // // //                                     borderRadius: BorderRadius.circular(25),
// // // //                                   ),
// // // //                                   elevation: 8,
// // // //                                 ),
// // // //                                 child: Row(
// // // //                                   mainAxisSize: MainAxisSize.min,
// // // //                                   children: [
// // // //                                     Icon(Icons.refresh, size: 24),
// // // //                                     SizedBox(width: 8),
// // // //                                     Text(
// // // //                                       'RESET',
// // // //                                       style: TextStyle(
// // // //                                         fontSize: 18,
// // // //                                         fontWeight: FontWeight.bold,
// // // //                                       ),
// // // //                                     ),
// // // //                                   ],
// // // //                                 ),
// // // //                               ),
// // // //                             ),
// // // //                           ],
// // // //                         ),
// // // //                       ),
// // // //                     ],
// // // //                   ),

// // // //                   // Win effect overlay
// // // //                   if (showWinEffect)
// // // //                     Container(
// // // //                       color: Colors.black.withOpacity(0.5),
// // // //                       child: Center(
// // // //                         child: AnimatedBuilder(
// // // //                           animation: _pulseAnimation,
// // // //                           builder: (context, child) {
// // // //                             return Transform.scale(
// // // //                               scale: _pulseAnimation.value,
// // // //                               child: Container(
// // // //                                 padding: EdgeInsets.all(30),
// // // //                                 decoration: BoxDecoration(
// // // //                                   color: Colors.white,
// // // //                                   borderRadius: BorderRadius.circular(20),
// // // //                                   boxShadow: [
// // // //                                     BoxShadow(
// // // //                                       color: Colors.black26,
// // // //                                       blurRadius: 20,
// // // //                                       spreadRadius: 5,
// // // //                                     ),
// // // //                                   ],
// // // //                                 ),
// // // //                                 child: Column(
// // // //                                   mainAxisSize: MainAxisSize.min,
// // // //                                   children: [
// // // //                                     Icon(
// // // //                                       Icons.emoji_events,
// // // //                                       color: Color(0xFFFFD700), // Gold color
// // // //                                       size: 80,
// // // //                                     ),
// // // //                                     SizedBox(height: 20),
// // // //                                     Text(
// // // //                                       gameStatus,
// // // //                                       style: TextStyle(
// // // //                                         fontSize: 24,
// // // //                                         fontWeight: FontWeight.bold,
// // // //                                         color: Colors.black87,
// // // //                                       ),
// // // //                                       textAlign: TextAlign.center,
// // // //                                     ),
// // // //                                     SizedBox(height: 20),
// // // //                                     ElevatedButton(
// // // //                                       onPressed: resetGame,
// // // //                                       style: ElevatedButton.styleFrom(
// // // //                                         backgroundColor: Colors.blue,
// // // //                                         foregroundColor: Colors.white,
// // // //                                         padding: EdgeInsets.symmetric(
// // // //                                             horizontal: 30, vertical: 15),
// // // //                                         shape: RoundedRectangleBorder(
// // // //                                           borderRadius:
// // // //                                               BorderRadius.circular(25),
// // // //                                         ),
// // // //                                       ),
// // // //                                       child: Text(
// // // //                                         'Play Again',
// // // //                                         style: TextStyle(
// // // //                                           fontSize: 18,
// // // //                                           fontWeight: FontWeight.bold,
// // // //                                         ),
// // // //                                       ),
// // // //                                     ),
// // // //                                   ],
// // // //                                 ),
// // // //                               ),
// // // //                             );
// // // //                           },
// // // //                         ),
// // // //                       ),
// // // //                     ),
// // // //                 ],
// // // //               ),
// // // //             ),
// // // //           );
// // // //         },
// // // //       ),
// // // //     );
// // // //   }

// // // //   IconData _getGestureIcon(String gestureType) {
// // // //     switch (gestureType) {
// // // //       case 'count':
// // // //         return Icons.touch_app;
// // // //       case 'fist':
// // // //         return Icons.pan_tool;
// // // //       case 'peace':
// // // //         return Icons.front_hand;
// // // //       case 'point':
// // // //         return Icons.touch_app;
// // // //       case 'high_five':
// // // //         return Icons.waving_hand;
// // // //       case 'pinch':
// // // //         return Icons.zoom_in_map; // Used zoom_in_map as pinch icon
// // // //       default:
// // // //         return Icons.gesture;
// // // //     }
// // // //   }
// // // // }




// // // import 'package:flutter/material.dart';

// // // void main() {
// // //   runApp(DividerGameApp());
// // // }

// // // class DividerGameApp extends StatelessWidget {
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return MaterialApp(
// // //       title: 'Divider Game',
// // //       debugShowCheckedModeBanner: false,
// // //       theme: ThemeData(
// // //         brightness: Brightness.dark,
// // //         primarySwatch: Colors.blue,
// // //         fontFamily: 'Arial',
// // //       ),
// // //       home: DividerGameScreen(),
// // //     );
// // //   }
// // // }

// // // class DividerGameScreen extends StatefulWidget {
// // //   @override
// // //   State<DividerGameScreen> createState() => _DividerGameScreenState();
// // // }

// // // class _DividerGameScreenState extends State<DividerGameScreen> {
// // //   // Each player: [leftHand, rightHand]
// // //   List<int> p1 = [1, 1];
// // //   List<int> p2 = [1, 1];
// // //   int currentPlayer = 1; // 1 or 2
// // //   String? winner;

// // //   // Split dialog state
// // //   bool showSplitDialog = false;
// // //   List<int> splitPreview = [0, 0];

// // //   void resetGame() {
// // //     setState(() {
// // //       p1 = [1, 1];
// // //       p2 = [1, 1];
// // //       currentPlayer = 1;
// // //       winner = null;
// // //       showSplitDialog = false;
// // //     });
// // //   }

// // //   bool isGameOver() {
// // //     return (p1[0] == 0 && p1[1] == 0) || (p2[0] == 0 && p2[1] == 0);
// // //   }

// // //   void checkWinner() {
// // //     if (p1[0] == 0 && p1[1] == 0) {
// // //       winner = "Player 2";
// // //     } else if (p2[0] == 0 && p2[1] == 0) {
// // //       winner = "Player 1";
// // //     }
// // //   }

// // //   // Returns player hands for [current, opponent]
// // //   List<List<int>> getCurrentPlayers() {
// // //     return currentPlayer == 1 ? [p1, p2] : [p2, p1];
// // //   }

// // //   void doTap(int myHand, int theirHand) {
// // //     setState(() {
// // //       var players = getCurrentPlayers();
// // //       var me = players[0];
// // //       var them = players[1];

// // //       if (me[myHand] == 0 || them[theirHand] == 0) return;

// // //       them[theirHand] += me[myHand];
// // //       if (them[theirHand] >= 5) them[theirHand] = 0;

// // //       if (currentPlayer == 1) {
// // //         p2 = List<int>.from(them);
// // //       } else {
// // //         p1 = List<int>.from(them);
// // //       }

// // //       endTurn();
// // //     });
// // //   }

// // //   bool canSplit(List<int> hand) {
// // //     int sum = hand[0] + hand[1];
// // //     if (sum <= 1) return false;
// // //     if (hand[0] == 0 || hand[1] == 0) {
// // //       // Only allow splits if both hands will change and both hands get a nonzero value
// // //       int a = sum ~/ 2, b = sum - (sum ~/ 2);
// // //       return (a != hand[0] || b != hand[1]) && a > 0 && b > 0;
// // //     }
// // //     // Don't allow splits if both hands already nonzero
// // //     return false;
// // //   }

// // //   void doSplit(int a, int b) {
// // //     setState(() {
// // //       var players = getCurrentPlayers();
// // //       var me = players[0];

// // //       me[0] = a;
// // //       me[1] = b;
// // //       if (currentPlayer == 1) {
// // //         p1 = List<int>.from(me);
// // //       } else {
// // //         p2 = List<int>.from(me);
// // //       }
// // //       showSplitDialog = false;
// // //       endTurn();
// // //     });
// // //   }

// // //   void endTurn() {
// // //     checkWinner();
// // //     if (!isGameOver()) {
// // //       setState(() {
// // //         currentPlayer = 3 - currentPlayer;
// // //       });
// // //     }
// // //   }

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     var players = getCurrentPlayers();
// // //     var me = players[0];
// // //     var them = players[1];

// // //     return Scaffold(
// // //       appBar: AppBar(
// // //         title: const Text('Divider Game'),
// // //         actions: [
// // //           IconButton(onPressed: resetGame, icon: Icon(Icons.refresh)),
// // //         ],
// // //       ),
// // //       body: winner != null ? _buildGameOver() : _buildGameUI(me, them),
// // //     );
// // //   }

// // //   Widget _buildGameUI(List<int> me, List<int> them) {
// // //     return Padding(
// // //       padding: const EdgeInsets.all(16.0),
// // //       child: Column(
// // //         children: [
// // //           _playerHandsRow("Player 2", p2, highlight: currentPlayer == 2),
// // //           const SizedBox(height: 30),
// // //           Divider(thickness: 2),
// // //           const SizedBox(height: 30),
// // //           _playerHandsRow("Player 1", p1, highlight: currentPlayer == 1),
// // //           const Spacer(),
// // //           Text(
// // //             "Current Turn: Player $currentPlayer",
// // //             style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
// // //           ),
// // //           const SizedBox(height: 16),
// // //           if (showSplitDialog)
// // //             _splitDialog()
// // //           else
// // //             _controlPanel(me, them),
// // //         ],
// // //       ),
// // //     );
// // //   }

// // //   Widget _playerHandsRow(String name, List<int> hands, {bool highlight = false}) {
// // //     return Column(
// // //       children: [
// // //         Text(
// // //           name,
// // //           style: TextStyle(
// // //             fontSize: 18,
// // //             fontWeight: FontWeight.bold,
// // //             color: highlight ? Colors.amber : Colors.white,
// // //           ),
// // //         ),
// // //         const SizedBox(height: 8),
// // //         Row(
// // //           mainAxisAlignment: MainAxisAlignment.center,
// // //           children: [
// // //             _handCircle(hands[0], "L"),
// // //             const SizedBox(width: 32),
// // //             _handCircle(hands[1], "R"),
// // //           ],
// // //         ),
// // //       ],
// // //     );
// // //   }

// // //   Widget _handCircle(int val, String label) {
// // //     return Column(
// // //       children: [
// // //         Material(
// // //           elevation: 6,
// // //           shape: const CircleBorder(),
// // //           color: val == 0 ? Colors.grey.shade700 : Colors.blueGrey.shade800,
// // //           child: Container(
// // //             width: 70,
// // //             height: 70,
// // //             alignment: Alignment.center,
// // //             child: Text(
// // //               val > 0 ? val.toString() : "X",
// // //               style: TextStyle(
// // //                 fontSize: 32,
// // //                 color: val > 0 ? Colors.cyanAccent : Colors.red,
// // //                 fontWeight: FontWeight.bold,
// // //               ),
// // //             ),
// // //           ),
// // //         ),
// // //         const SizedBox(height: 5),
// // //         Text(label, style: TextStyle(fontSize: 14, color: Colors.white70)),
// // //       ],
// // //     );
// // //   }

// // //   Widget _controlPanel(List<int> me, List<int> them) {
// // //     return Column(
// // //       children: [
// // //         Text(
// // //           "Choose your move:",
// // //           style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
// // //         ),
// // //         const SizedBox(height: 10),
// // //         Wrap(
// // //           spacing: 16,
// // //           runSpacing: 8,
// // //           alignment: WrapAlignment.center,
// // //           children: [
// // //             // All valid tap moves
// // //             for (var myHandIdx = 0; myHandIdx < 2; myHandIdx++)
// // //               for (var theirHandIdx = 0; theirHandIdx < 2; theirHandIdx++)
// // //                 if (me[myHandIdx] > 0 && them[theirHandIdx] > 0)
// // //                   ElevatedButton(
// // //                     onPressed: () => doTap(myHandIdx, theirHandIdx),
// // //                     child: Text(
// // //                         "Tap: ${myHandIdx == 0 ? "L" : "R"} → Opponent ${theirHandIdx == 0 ? "L" : "R"}"),
// // //                   ),
// // //             if (canSplit(me))
// // //               ElevatedButton.icon(
// // //                 onPressed: () {
// // //                   var sum = me[0] + me[1];
// // //                   var a = sum ~/ 2, b = sum - (sum ~/ 2);
// // //                   setState(() {
// // //                     showSplitDialog = true;
// // //                     splitPreview = [a, b];
// // //                   });
// // //                 },
// // //                 icon: Icon(Icons.call_split),
// // //                 label: const Text("Split"),
// // //               ),
// // //           ],
// // //         ),
// // //       ],
// // //     );
// // //   }

// // //   Widget _splitDialog() {
// // //     var players = getCurrentPlayers();
// // //     var me = players[0];
// // //     int sum = me[0] + me[1];
// // //     List<List<int>> options = [];

// // //     // Only valid splits: both hands not equal to the current, both nonzero, sum correct
// // //     for (int a = 1; a < sum; a++) {
// // //       int b = sum - a;
// // //       if ((a != me[0] || b != me[1]) && a > 0 && b > 0) {
// // //         options.add([a, b]);
// // //       }
// // //     }
// // //     return AlertDialog(
// // //       title: const Text("Choose Split"),
// // //       content: Column(
// // //         mainAxisSize: MainAxisSize.min,
// // //         children: [
// // //           for (var opt in options)
// // //             ListTile(
// // //               leading: Icon(Icons.fingerprint),
// // //               title: Text("L: ${opt[0]}, R: ${opt[1]}"),
// // //               onTap: () => doSplit(opt[0], opt[1]),
// // //             ),
// // //         ],
// // //       ),
// // //       actions: [
// // //         TextButton(
// // //           onPressed: () => setState(() => showSplitDialog = false),
// // //           child: const Text("Cancel"),
// // //         )
// // //       ],
// // //     );
// // //   }

// // //   Widget _buildGameOver() {
// // //     return Center(
// // //       child: Column(
// // //         mainAxisAlignment: MainAxisAlignment.center,
// // //         children: [
// // //           Icon(Icons.emoji_events, size: 90, color: Colors.amber),
// // //           const SizedBox(height: 25),
// // //           Text(
// // //             "Game Over!\n$winner wins!",
// // //             style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
// // //             textAlign: TextAlign.center,
// // //           ),
// // //           const SizedBox(height: 30),
// // //           ElevatedButton.icon(
// // //             icon: Icon(Icons.replay),
// // //             label: Text("Play Again"),
// // //             onPressed: resetGame,
// // //             style: ElevatedButton.styleFrom(
// // //               padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
// // //               textStyle: TextStyle(fontSize: 20),
// // //             ),
// // //           ),
// // //         ],
// // //       ),
// // //     );
// // //   }
// // // }





















// // import 'package:flutter/material.dart';
// // import 'package:flutter_animate/flutter_animate.dart';
// // import 'package:glow/glow.dart';
// // import 'package:lottie/lottie.dart';
// // import 'package:google_fonts/google_fonts.dart';

// // void main() {
// //   runApp(DividerGameApp());
// // }

// // class DividerGameApp extends StatelessWidget {
// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       title: 'Divider Game Deluxe',
// //       debugShowCheckedModeBanner: false,
// //       theme: ThemeData.dark().copyWith(
// //         textTheme: GoogleFonts.doHyeonTextTheme(
// //           ThemeData.dark().textTheme,
// //         ),
// //       ),
// //       home: DividerGameScreen(),
// //     );
// //   }
// // }

// // class DividerGameScreen extends StatefulWidget {
// //   @override
// //   State<DividerGameScreen> createState() => _DividerGameScreenState();
// // }

// // class _DividerGameScreenState extends State<DividerGameScreen> {
// //   List<int> p1 = [1, 1];
// //   List<int> p2 = [1, 1];
// //   int currentPlayer = 1;
// //   String? winner;
// //   bool showSplitDialog = false;

// //   void resetGame() => setState(() {
// //     p1 = [1,1];
// //     p2 = [1,1];
// //     currentPlayer = 1;
// //     winner = null;
// //     showSplitDialog = false;
// //   });

// //   bool get isGameOver =>
// //     (p1[0] == 0 && p1[1] == 0) ||
// //     (p2[0] == 0 && p2[1] == 0);

// //   void checkWinner() {
// //     if (p1[0] == 0 && p1[1] == 0) winner = "Player 2";
// //     else if (p2[0] == 0 && p2[1] == 0) winner = "Player 1";
// //   }

// //   List<List<int>> getCurrentPlayers() =>
// //       currentPlayer == 1 ? [p1, p2] : [p2, p1];

// //   void endTurn() {
// //     checkWinner();
// //     if (!isGameOver) {
// //       setState(() => currentPlayer = 3 - currentPlayer);
// //     }
// //   }

// //   void doTap(int myHand, int theirHand) {
// //     setState(() {
// //       var players = getCurrentPlayers();
// //       var me = players[0], them = players[1];

// //       if (me[myHand] == 0 || them[theirHand] == 0) return;

// //       them[theirHand] += me[myHand];
// //       if (them[theirHand] >= 5) them[theirHand] = 0;

// //       if (currentPlayer == 1) p2 = [...them];
// //       else p1 = [...them];

// //       endTurn();
// //     });
// //   }

// //   bool canSplit(List<int> hand) {
// //     int sum = hand[0] + hand[1];
// //     if (sum <= 1) return false;
// //     if (hand.contains(0)) {
// //       int a = sum ~/ 2, b = sum - a;
// //       return (a != hand[0] || b != hand[1]) && a > 0 && b > 0;
// //     }
// //     return false;
// //   }

// //   void doSplit(int a, int b) {
// //     setState(() {
// //       var players = getCurrentPlayers();
// //       var me = players[0];
// //       me[0] = a; me[1] = b;
// //       if (currentPlayer == 1) p1 = [...me];
// //       else p2 = [...me];
// //       showSplitDialog = false;
// //       endTurn();
// //     });
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     var players = getCurrentPlayers();
// //     var me = players[0], them = players[1];

// //     return Scaffold(
// //       appBar: AppBar(
// //         title: Text('Divider Game Deluxe'),
// //         actions: [
// //           IconButton(icon: Icon(Icons.refresh), onPressed: resetGame)
// //         ],
// //       ),
// //       body: winner != null ? _buildGameOver() : _buildGameUI(me, them),
// //     );
// //   }

// //   Widget _buildGameUI(List<int> me, List<int> them) {
// //     return Stack(
// //       children: [
// //         Positioned.fill(
// //           child: GlowContainer(
// //             glowColor: Colors.blueGrey.shade900,
// //             endRadius: 200,
// //             child: Container(color: Colors.transparent),
// //           ),
// //         ),
// //         Padding(
// //           padding: const EdgeInsets.all(16),
// //           child: Column(
// //             children: [
// //               _playerHandsRow("Player 2", p2, highlighted: currentPlayer == 2),
// //               SizedBox(height: 30),
// //               Divider(thickness: 2).animate().fadeIn(duration: 400.ms),
// //               SizedBox(height: 30),
// //               _playerHandsRow("Player 1", p1, highlighted: currentPlayer == 1),
// //               Spacer(),
// //               Text(
// //                 "Turn: Player $currentPlayer",
// //                 style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
// //               ).animate().pulse(duration: 800.ms),
// //               SizedBox(height: 20),
// //               showSplitDialog ? _splitDialog(me) : _controlPanel(me, them),
// //             ],
// //           ),
// //         ),
// //       ],
// //     );
// //   }

// //   Widget _playerHandsRow(String name, List<int> hands, {bool highlighted = false}) {
// //     return Column(
// //       children: [
// //         Text(
// //           name,
// //           style: TextStyle(
// //             fontSize: 22,
// //             fontWeight: FontWeight.bold,
// //             color: highlighted ? Colors.amber : Colors.white
// //           )
// //         ),
// //         SizedBox(height: 12),
// //         Row(
// //           mainAxisAlignment: MainAxisAlignment.center,
// //           children: [
// //             _handCircle(hands[0], "L"),
// //             SizedBox(width: 40),
// //             _handCircle(hands[1], "R"),
// //           ],
// //         ),
// //       ],
// //     );
// //   }

// //   Widget _handCircle(int val, String label) {
// //     return Column(
// //       children: [
// //         GlowContainer(
// //           glowColor: val>0 ? Colors.cyanAccent : Colors.redAccent,
// //           endRadius: val>0 ? 16 : 12,
// //           child: AnimatedContainer(
// //             duration: 300.ms,
// //             width: 70,
// //             height: 70,
// //             alignment: Alignment.center,
// //             decoration: BoxDecoration(
// //               shape: BoxShape.circle,
// //               color: val==0 ? Colors.grey[800] : Colors.blueGrey[700],
// //               boxShadow: [
// //                 BoxShadow(
// //                   color: val>0 ? Colors.cyanAccent.withOpacity(0.6) : Colors.redAccent.withOpacity(0.6),
// //                   blurRadius: 12,
// //                 ),
// //               ],
// //             ),
// //             child: Text(
// //               val>0 ? "$val" : "X",
// //               style: TextStyle(
// //                 fontSize: 32,
// //                 fontWeight: FontWeight.bold,
// //                 color: val>0 ? Colors.cyanAccent : Colors.redAccent
// //               ),
// //             ),
// //           ).animate().scale(
// //             duration: 200.ms,
// //             begin: 0.9,
// //             end: 1.0,
// //             curve: Curves.easeOut,
// //           ),
// //         ),
// //         SizedBox(height: 4),
// //         Text(label, style: TextStyle(fontSize: 14, color: Colors.white70)),
// //       ],
// //     );
// //   }

// //   Widget _controlPanel(List<int> me, List<int> them) {
// //     return Column(
// //       children: [
// //         Text("Your move:", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
// //         SizedBox(height: 12),
// //         Wrap(
// //           spacing: 12,
// //           runSpacing: 8,
// //           alignment: WrapAlignment.center,
// //           children: [
// //             for (int i = 0; i < 2; i++)
// //               for (int j = 0; j < 2; j++)
// //                 if (me[i] > 0 && them[j] > 0)
// //                   ElevatedButton(
// //                     onPressed: () => doTap(i, j),
// //                     child: Text("Tap ${i==0?'L':'R'}→Opp ${j==0?'L':'R'}")
// //                           .animate().fadeIn(duration: 300.ms),
// //                   ),
// //             if (canSplit(me))
// //               ElevatedButton.icon(
// //                 icon: Icon(Icons.call_split),
// //                 label: Text("Split"),
// //                 onPressed: () => setState(() => showSplitDialog = true),
// //               ).animate().shake(duration: 900.ms),
// //           ],
// //         ),
// //       ],
// //     );
// //   }

// //   Widget _splitDialog(List<int> me) {
// //     int sum = me[0] + me[1];
// //     List<List<int>> opts = [
// //       for (int a = 1; a < sum; a++)
// //         if (sum-a > 0 && (a != me[0] || sum-a != me[1]))
// //           [a, sum - a]
// //     ];

// //     return Center(
// //       child: Material(
// //         color: Colors.blueGrey.shade900.withOpacity(0.9),
// //         borderRadius: BorderRadius.circular(20),
// //         child: Container(
// //           padding: EdgeInsets.all(16),
// //           child: Column(
// //             mainAxisSize: MainAxisSize.min,
// //             children: [
// //               Text("Choose Split", style: TextStyle(fontSize: 22)),
// //               SizedBox(height: 12),
// //               for (var o in opts)
// //                 ListTile(
// //                   title: Text("L: ${o[0]}, R: ${o[1]}"),
// //                   onTap: () => doSplit(o[0], o[1]),
// //                 ),
// //               Align(
// //                 alignment: Alignment.centerRight,
// //                 child: TextButton(
// //                   onPressed: () => setState(() => showSplitDialog = false),
// //                   child: Text("Cancel"),
// //                 ),
// //               )
// //             ],
// //           ),
// //         ).animate().scale(duration: 300.ms, begin: 0, end: 1, curve: Curves.easeOutBack),
// //       ),
// //     );
// //   }

// //   Widget _buildGameOver() {
// //     return Center(
// //       child: Column(
// //         mainAxisAlignment: MainAxisAlignment.center,
// //         children: [
// //           Lottie.asset(
// //             'assets/animations/victory.json',
// //             width: 200,
// //             repeat: false,
// //           ),
// //           SizedBox(height: 20),
// //           Text(
// //             "Game Over!\n$winner wins!",
// //             style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
// //             textAlign: TextAlign.center,
// //           ).animate().fadeIn(),
// //           SizedBox(height: 24),
// //           ElevatedButton.icon(
// //             icon: Icon(Icons.replay),
// //             label: Text("Play Again"),
// //             onPressed: resetGame,
// //           ).animate().shake(),
// //         ],
// //       ),
// //     );
// //   }
// // }





// import 'package:flutter/material.dart';
// import 'package:flutter_animate/flutter_animate.dart';
// import 'package:flutter_glow/flutter_glow.dart';
// import 'package:lottie/lottie.dart';
// import 'package:google_fonts/google_fonts.dart';

// void main() {
//   runApp(DividerGameApp());
// }

// class DividerGameApp extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Divider Game Deluxe',
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData.dark().copyWith(
//         textTheme: GoogleFonts.doHyeonTextTheme(
//           ThemeData.dark().textTheme,
//         ),
//       ),
//       home: DividerGameScreen(),
//     );
//   }
// }

// class DividerGameScreen extends StatefulWidget {
//   @override
//   State<DividerGameScreen> createState() => _DividerGameScreenState();
// }

// class _DividerGameScreenState extends State<DividerGameScreen> {
//   List<int> p1 = [1, 1];
//   List<int> p2 = [1, 1];
//   int currentPlayer = 1;
//   String? winner;
//   bool showSplitDialog = false;

//   void resetGame() => setState(() {
//     p1 = [1, 1];
//     p2 = [1, 1];
//     currentPlayer = 1;
//     winner = null;
//     showSplitDialog = false;
//   });

//   bool get isGameOver =>
//     (p1[0] == 0 && p1[1] == 0) ||
//     (p2[0] == 0 && p2[1] == 0);

//   void checkWinner() {
//     if (p1[0] == 0 && p1[1] == 0) winner = "Player 2";
//     else if (p2[0] == 0 && p2[1] == 0) winner = "Player 1";
//   }

//   List<List<int>> getCurrentPlayers() =>
//       currentPlayer == 1 ? [p1, p2] : [p2, p1];

//   void endTurn() {
//     checkWinner();
//     if (!isGameOver) {
//       setState(() => currentPlayer = 3 - currentPlayer);
//     }
//   }

//   void doTap(int myHand, int theirHand) {
//     setState(() {
//       var players = getCurrentPlayers();
//       var me = players[0], them = players[1];

//       if (me[myHand] == 0 || them[theirHand] == 0) return;

//       them[theirHand] += me[myHand];
//       if (them[theirHand] >= 5) them[theirHand] = 0;

//       if (currentPlayer == 1) p2 = [...them];
//       else p1 = [...them];

//       endTurn();
//     });
//   }

//   bool canSplit(List<int> hand) {
//     int sum = hand[0] + hand[1];
//     if (sum <= 1) return false;
//     if (hand.contains(0)) {
//       int a = sum ~/ 2, b = sum - a;
//       return (a != hand[0] || b != hand[1]) && a > 0 && b > 0;
//     }
//     return false;
//   }

//   void doSplit(int a, int b) {
//     setState(() {
//       var players = getCurrentPlayers();
//       var me = players[0];
//       me[0] = a; me[1] = b;
//       if (currentPlayer == 1) p1 = [...me];
//       else p2 = [...me];
//       showSplitDialog = false;
//       endTurn();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     var players = getCurrentPlayers();
//     var me = players[0], them = players[1];

//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Divider Game Deluxe'),
//         actions: [
//           IconButton(icon: Icon(Icons.refresh), onPressed: resetGame)
//         ],
//       ),
//       body: winner != null ? _buildGameOver() : _buildGameUI(me, them),
//     );
//   }

//   Widget _buildGameUI(List<int> me, List<int> them) {
//     return Stack(
//       children: [
//         Positioned.fill(
//           child: GlowContainer(
//             color: Colors.transparent,
//             glowColor: Colors.blueGrey.shade900,
//             spreadRadius: 40,
//             child: Container(color: Colors.transparent),
//           ),
//         ),
//         Padding(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             children: [
//               _playerHandsRow("Player 2", p2, highlighted: currentPlayer == 2),
//               SizedBox(height: 30),
//               Divider(thickness: 2).animate().fadeIn(duration: 400.ms),
//               SizedBox(height: 30),
//               _playerHandsRow("Player 1", p1, highlighted: currentPlayer == 1),
//               Spacer(),
//               Text(
//                 "Turn: Player $currentPlayer",
//                 style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//               )
//               .animate(
//                 onPlay: (controller) => controller.repeat()
//               )
//               .scale(
//                 begin: Offset(1.0, 1.0), end: Offset(1.15, 1.15), duration: 800.ms, curve: Curves.easeInOut
//               )
//               .then()
//               .scale(
//                 begin: Offset(1.15, 1.15), end: Offset(1.0, 1.0), duration: 800.ms, curve: Curves.easeInOut
//               ),
//               SizedBox(height: 20),
//               showSplitDialog ? _splitDialog(me) : _controlPanel(me, them),
//             ],
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _playerHandsRow(String name, List<int> hands, {bool highlighted = false}) {
//     return Column(
//       children: [
//         Text(
//           name,
//           style: TextStyle(
//             fontSize: 22,
//             fontWeight: FontWeight.bold,
//             color: highlighted ? Colors.amber : Colors.white
//           )
//         ),
//         SizedBox(height: 12),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             _handCircle(hands[0], "L"),
//             SizedBox(width: 40),
//             _handCircle(hands[1], "R"),
//           ],
//         ),
//       ],
//     );
//   }

//   Widget _handCircle(int val, String label) {
//     return Column(
//       children: [
//         GlowContainer(
//           color: val == 0 ? Colors.grey[800] : Colors.blueGrey[700],
//           glowColor: val > 0 ? Colors.cyanAccent : Colors.redAccent,
//           spreadRadius: val > 0 ? 16 : 12,
//           blurRadius: val > 0 ? 32 : 16,
//           child: AnimatedContainer(
//             duration: 300.ms,
//             width: 70,
//             height: 70,
//             alignment: Alignment.center,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               color: val == 0 ? Colors.grey[800] : Colors.blueGrey[700],
//               boxShadow: [
//                 BoxShadow(
//                   color: val > 0
//                       ? Colors.cyanAccent.withOpacity(0.6)
//                       : Colors.redAccent.withOpacity(0.6),
//                   blurRadius: 12,
//                 ),
//               ],
//             ),
//             child: Text(
//               val > 0 ? "$val" : "X",
//               style: TextStyle(
//                 fontSize: 32,
//                 fontWeight: FontWeight.bold,
//                 color: val > 0 ? Colors.cyanAccent : Colors.redAccent
//               ),
//             ),
//           ).animate().scale(
//             duration: 200.ms,
//             begin: Offset(0.9, 0.9),
//             end: Offset(1.0, 1.0),
//             curve: Curves.easeOut,
//           ),
//         ),
//         SizedBox(height: 4),
//         Text(label, style: TextStyle(fontSize: 14, color: Colors.white70)),
//       ],
//     );
//   }

//   Widget _controlPanel(List<int> me, List<int> them) {
//     return Column(
//       children: [
//         Text("Your move:", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
//         SizedBox(height: 12),
//         Wrap(
//           spacing: 12,
//           runSpacing: 8,
//           alignment: WrapAlignment.center,
//           children: [
//             for (int i = 0; i < 2; i++)
//               for (int j = 0; j < 2; j++)
//                 if (me[i] > 0 && them[j] > 0)
//                   ElevatedButton(
//                     onPressed: () => doTap(i, j),
//                     child: Text("Tap ${i == 0 ? 'L' : 'R'}→Opp ${j == 0 ? 'L' : 'R'}")
//                           .animate().fadeIn(duration: 300.ms),
//                   ),
//             if (canSplit(me))
//               ElevatedButton.icon(
//                 icon: Icon(Icons.call_split),
//                 label: Text("Split"),
//                 onPressed: () => setState(() => showSplitDialog = true),
//               ).animate().shake(duration: 900.ms),
//           ],
//         ),
//       ],
//     );
//   }

//   Widget _splitDialog(List<int> me) {
//     int sum = me[0] + me[1];
//     List<List<int>> opts = [
//       for (int a = 1; a < sum; a++)
//         if (sum - a > 0 && (a != me[0] || sum - a != me[1])) [a, sum - a]
//     ];

//     return Center(
//       child: Material(
//         color: Colors.blueGrey.shade900.withOpacity(0.9),
//         borderRadius: BorderRadius.circular(20),
//         child: Container(
//           padding: EdgeInsets.all(16),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Text("Choose Split", style: TextStyle(fontSize: 22)),
//               SizedBox(height: 12),
//               for (var o in opts)
//                 ListTile(
//                   title: Text("L: ${o[0]}, R: ${o[1]}"),
//                   onTap: () => doSplit(o[0], o[1]),
//                 ),
//               Align(
//                 alignment: Alignment.centerRight,
//                 child: TextButton(
//                   onPressed: () => setState(() => showSplitDialog = false),
//                   child: Text("Cancel"),
//                 ),
//               )
//             ],
//           ).animate().scale(duration: 300.ms, begin: Offset(0.0, 0.0), end: Offset(1.0, 1.0), curve: Curves.easeOutBack),
//         ),
//       ),
//     );
//   }

//   Widget _buildGameOver() {
//     return Center(
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Lottie.asset(
//             'assets/success.json', // Update this path as per your assets
//             width: 200,
//             repeat: false,
//           ),
//           SizedBox(height: 20),
//           Text(
//             "Game Over!\n$winner wins!",
//             style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
//             textAlign: TextAlign.center,
//           ).animate().fadeIn(),
//           SizedBox(height: 24),
//           ElevatedButton.icon(
//             icon: Icon(Icons.replay),
//             label: Text("Play Again"),
//             onPressed: resetGame,
//           ).animate().shake(),
//         ],
//       ),
//     );
//   }
// }














































import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_glow/flutter_glow.dart';
import 'package:lottie/lottie.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(DividerGameApp());
}

class DividerGameApp extends StatelessWidget {
  const DividerGameApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Divider Game Deluxe',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        textTheme: GoogleFonts.doHyeonTextTheme(
          ThemeData.dark().textTheme,
        ),
      ),
      home: DividerGameScreen(),
    );
  }
}

class DividerGameScreen extends StatefulWidget {
  const DividerGameScreen({super.key});

  @override
  State<DividerGameScreen> createState() => _DividerGameScreenState();
}

class _DividerGameScreenState extends State<DividerGameScreen> {
  List<int> p1 = [1, 1];
  List<int> p2 = [1, 1];
  int currentPlayer = 1;
  String? winner;
  bool showSplitDialog = false;

  void resetGame() => setState(() {
        p1 = [1, 1];
        p2 = [1, 1];
        currentPlayer = 1;
        winner = null;
        showSplitDialog = false;
      });

  bool get isGameOver =>
      (p1[0] == 0 && p1[1] == 0) || (p2[0] == 0 && p2[1] == 0);

  void checkWinner() {
    if (p1[0] == 0 && p1[1] == 0) {
      winner = "Player 2";
    } else if (p2[0] == 0 && p2[1] == 0) winner = "Player 1";
  }

  List<List<int>> getCurrentPlayers() =>
      currentPlayer == 1 ? [p1, p2] : [p2, p1];

  void endTurn() {
    checkWinner();
    if (!isGameOver) {
      setState(() => currentPlayer = 3 - currentPlayer);
    }
  }

  void doTap(int myHand, int theirHand) {
    setState(() {
      var players = getCurrentPlayers();
      var me = players[0], them = players[1];

      if (me[myHand] == 0 || them[theirHand] == 0) return;

      them[theirHand] += me[myHand];
      if (them[theirHand] >= 5) them[theirHand] = 0;

      if (currentPlayer == 1) {
        p2 = [...them];
      } else {
        p1 = [...them];
      }

      endTurn();
    });
  }

  bool canSplit(List<int> hand) {
    int sum = hand[0] + hand[1];
    if (sum <= 1) return false;
    if (hand.contains(0)) {
      int a = sum ~/ 2, b = sum - a;
      return (a != hand[0] || b != hand[1]) && a > 0 && b > 0;
    }
    return false;
  }

  void doSplit(int a, int b) {
    setState(() {
      var players = getCurrentPlayers();
      var me = players[0];
      me[0] = a;
      me[1] = b;
      if (currentPlayer == 1) {
        p1 = [...me];
      } else {
        p2 = [...me];
      }
      showSplitDialog = false;
      endTurn();
    });
  }

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    var players = getCurrentPlayers();
    var me = players[0], them = players[1];

    return Scaffold(
      key: _scaffoldKey,
      drawer: _buildAboutDrawer(),
      appBar: AppBar(
        leading: IconButton(
          icon: _HamburgerIcon(),
          onPressed: () {
            _scaffoldKey.currentState?.openDrawer();
          },
          tooltip: "About Game",
        ),
        title: Text('Divider Game Deluxe'),
        actions: [
          IconButton(icon: Icon(Icons.refresh), onPressed: resetGame)
        ],
      ),
      body: winner != null ? _buildGameOver() : _buildGameUI(me, them),
    );
  }

  Widget _buildAboutDrawer() {
    return Drawer(
      child: Container(
        color: Colors.blueGrey.shade900,
        child: ListView(
          padding: EdgeInsets.symmetric(vertical: 40.0, horizontal: 18.0),
          children: [
            Center(
              child: Icon(Icons.games, size: 64, color: Colors.cyanAccent),
            ),
            SizedBox(height: 28),
            Text(
              "Game Title",
              style:
                  TextStyle(fontWeight: FontWeight.bold, fontSize: 22, color: Colors.cyanAccent),
            ),
            SizedBox(height: 8),
            Text(
              "Divider Game Deluxe",
              style: TextStyle(fontSize: 18),
            ),
            Divider(height: 32, color: Colors.cyanAccent),
            Text(
              "Game Detail",
              style:
                  TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Colors.cyanAccent),
            ),
            SizedBox(height: 6),
            Text(
              "A classic hand game for two players! Take turns to tap or split hands, and try to knock out both hands of your opponent.",
              style: TextStyle(fontSize: 16),
            ),
            Divider(height: 32, color: Colors.cyanAccent),
            Text(
              "How to Play",
              style:
                  TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Colors.cyanAccent),
            ),
            SizedBox(height: 6),
            Text(
              "• Each player starts with 1 finger on each hand.\n"
              "• On your turn, tap one of your hands on your opponent's to add your fingers to theirs.\n"
              "• Any hand with 5 or more fingers is 'knocked out' (goes to 0).\n"
              "• You may split your fingers between your own hands if possible.\n"
              "• First to knock out both opponent's hands wins!",
              style: TextStyle(fontSize: 16),
            ),
            Divider(height: 32, color: Colors.cyanAccent),
            Text(
              "Owner of the Game",
              style:
                  TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Colors.cyanAccent),
            ),
            SizedBox(height: 4),
            Text(
              "Anshul Raut",
              style: TextStyle(fontSize: 16, color: Colors.amberAccent),
            ),
            SizedBox(height: 20),
            Center(
              child: Text(
                "Made with Flutter",
                style: TextStyle(color: Colors.white38, fontSize: 13),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGameUI(List<int> me, List<int> them) {
    return Stack(
      children: [
        Positioned.fill(
          child: GlowContainer(
            color: Colors.transparent,
            glowColor: Colors.blueGrey.shade900,
            spreadRadius: 40,
            child: Container(color: Colors.transparent),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _playerHandsRow("Player 2", p2, highlighted: currentPlayer == 2),
              SizedBox(height: 30),
              Divider(thickness: 2).animate().fadeIn(duration: 400.ms),
              SizedBox(height: 30),
              _playerHandsRow("Player 1", p1, highlighted: currentPlayer == 1),
              Spacer(),
              Text(
                "Turn: Player $currentPlayer",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              )
                  .animate(onPlay: (c) => c.repeat())
                  .scale(
                    begin: Offset(1.0, 1.0),
                    end: Offset(1.15, 1.15),
                    duration: 800.ms,
                    curve: Curves.easeInOut,
                  )
                  .then()
                  .scale(
                    begin: Offset(1.15, 1.15),
                    end: Offset(1.0, 1.0),
                    duration: 800.ms,
                    curve: Curves.easeInOut,
                  ),
              SizedBox(height: 20),
              showSplitDialog ? _splitDialog(me) : _controlPanel(me, them),
            ],
          ),
        ),
      ],
    );
  }

  Widget _playerHandsRow(String name, List<int> hands, {bool highlighted = false}) {
    return Column(
      children: [
        Text(
          name,
          style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: highlighted ? Colors.amber : Colors.white),
        ),
        SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _handCircle(hands[0], "L"),
            SizedBox(width: 40),
            _handCircle(hands[1], "R"),
          ],
        ),
      ],
    );
  }

  Widget _handCircle(int val, String label) {
    return Column(
      children: [
        GlowContainer(
          color: val == 0 ? Colors.grey[800] : Colors.blueGrey[700],
          glowColor: val > 0 ? Colors.cyanAccent : Colors.redAccent,
          spreadRadius: val > 0 ? 16 : 12,
          blurRadius: val > 0 ? 32 : 16,
          child: AnimatedContainer(
            duration: 300.ms,
            width: 70,
            height: 70,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: val == 0 ? Colors.grey[800] : Colors.blueGrey[700],
              boxShadow: [
                BoxShadow(
                  color: val > 0
                      ? Colors.cyanAccent.withOpacity(0.6)
                      : Colors.redAccent.withOpacity(0.6),
                  blurRadius: 12,
                ),
              ],
            ),
            child: Text(
              val > 0 ? "$val" : "X",
              style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: val > 0 ? Colors.cyanAccent : Colors.redAccent),
            ),
          ).animate().scale(
                duration: 200.ms,
                begin: Offset(0.9, 0.9),
                end: Offset(1.0, 1.0),
                curve: Curves.easeOut,
              ),
        ),
        SizedBox(height: 4),
        Text(label, style: TextStyle(fontSize: 14, color: Colors.white70)),
      ],
    );
  }

  Widget _controlPanel(List<int> me, List<int> them) {
    return Column(
      children: [
        Text("Your move:",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
        SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 8,
          alignment: WrapAlignment.center,
          children: [
            for (int i = 0; i < 2; i++)
              for (int j = 0; j < 2; j++)
                if (me[i] > 0 && them[j] > 0)
                  ElevatedButton(
                    onPressed: () => doTap(i, j),
                    child: Text(
                            "Tap ${i == 0 ? 'L' : 'R'}→Opp ${j == 0 ? 'L' : 'R'}")
                        .animate()
                        .fadeIn(duration: 300.ms),
                  ),
            if (canSplit(me))
              ElevatedButton.icon(
                icon: Icon(Icons.call_split),
                label: Text("Split"),
                onPressed: () => setState(() => showSplitDialog = true),
              ).animate().shake(duration: 900.ms),
          ],
        ),
      ],
    );
  }

  Widget _splitDialog(List<int> me) {
    int sum = me[0] + me[1];
    List<List<int>> opts = [
      for (int a = 1; a < sum; a++)
        if (sum - a > 0 && (a != me[0] || sum - a != me[1])) [a, sum - a]
    ];

    return Center(
      child: Material(
        color: Colors.blueGrey.shade900.withOpacity(0.9),
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Choose Split", style: TextStyle(fontSize: 22)),
              SizedBox(height: 12),
              for (var o in opts)
                ListTile(
                  title: Text("L: ${o[0]}, R: ${o[1]}"),
                  onTap: () => doSplit(o[0], o[1]),
                ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => setState(() => showSplitDialog = false),
                  child: Text("Cancel"),
                ),
              )
            ],
          ).animate().scale(
              duration: 300.ms,
              begin: Offset(0.0, 0.0),
              end: Offset(1.0, 1.0),
              curve: Curves.easeOutBack),
        ),
      ),
    );
  }

  Widget _buildGameOver() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset(
            'assets/success.json', // Ensure this asset exists or update path
            width: 200,
            repeat: false,
          ),
          SizedBox(height: 20),
          Text(
            "Game Over!\n$winner wins!",
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ).animate().fadeIn(),
          SizedBox(height: 24),
          ElevatedButton.icon(
            icon: Icon(Icons.replay),
            label: Text("Play Again"),
            onPressed: resetGame,
          ).animate().shake(),
        ],
      ),
    );
  }
}

// 3-line Hamburger icon widget (can be customized further)
class _HamburgerIcon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Icon(Icons.menu, size: 30, color: Colors.cyanAccent);
  }
}
