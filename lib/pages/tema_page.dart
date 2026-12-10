import 'package:flutter/material.dart';
import '../styles/tema_styles.dart';

class TemaPage extends StatelessWidget {
  const TemaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TemaStyles.backgroundColor,
      body: Stack(
        children: [
          Container(
            height: 290,
            decoration: const BoxDecoration(
              color: TemaStyles.primaryColor,
              border: Border(
                bottom: BorderSide(color: Color(0xFFEAE5D9), width: 1.5),
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Hábitos Atômicos",
                            style: TemaStyles.titleStyle,
                          ),
                          SizedBox(height: 4),
                          Text(
                            "James Clear",
                            style: TemaStyles.subtitleStyle,
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Icon(Icons.star, color: TemaStyles.accentColor, size: 20),
                          SizedBox(width: 4),
                          Text(
                            "4.8",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1E1E1E),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 12,
                        offset: Offset(0, 6),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      "assets/images/habitos_atomicos.png",
                      width: 135,
                      height: 195,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                    child: const SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Gênero", style: TemaStyles.sectionTitle),
                          SizedBox(height: 4),
                          Text(
                            "Desenvolvimento Pessoal / Psicologia Aplicada",
                            style: TemaStyles.infoText,
                          ),
                          Divider(height: 24, color: Color(0xFFEEEEEE)),

                          Text("Ideia Central", style: TemaStyles.sectionTitle),
                          SizedBox(height: 4),
                          Text(
                            "Melhoria contínua de 1% ao dia — foco em sistemas em vez de metas.",
                            style: TemaStyles.infoText,
                          ),
                          Divider(height: 24, color: Color(0xFFEEEEEE)),

                          Text("As 4 Leis da Mudança de Hábito", style: TemaStyles.sectionTitle),
                          SizedBox(height: 4),
                          Text(
                            "1. Torne óbvio\n"
                                "2. Torne atraente\n"
                                "3. Torne fácil\n"
                                "4. Torne satisfatório",
                            style: TemaStyles.infoText,
                          ),
                          Divider(height: 24, color: Color(0xFFEEEEEE)),

                          Text("Descrição", style: TemaStyles.sectionTitle),
                          SizedBox(height: 4),
                          Text(
                            "Um guia prático sobre como criar bons hábitos e quebrar os ruins. "
                                "O livro explica que a mudança real vem do efeito composto de pequenas "
                                "decisões diárias que transformam sua rotina ao longo do tempo.",
                            style: TemaStyles.descriptionStyle,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}