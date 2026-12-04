import 'package:flutter/material.dart';
import 'package:ai_student_assistant/profile.dart';
import 'package:ai_student_assistant/widgets/sidebar.dart';
const Color _background = Color(0xFFF5F5F5);
const Color _panel = Color(0xFFFFFFFF);
const Color _border = Color(0xFFE7E7EC);
const Color _dark = Color(0xFF1C1C1E);
const Color _textPrimary = Color(0xFF1D1B20);

class MathChatScreen extends StatefulWidget{
    const MathChatScreen({super.key});
    @override
    State<MathChatScreen> createState() => _MathChatScreenstate();

}

class _MathChatScreenstate extends State<MathChatScreen>{
  bool _isSubmitted = false;
  String _teksPrompt = '';
  String _teksResponse = 
     '''To solve this system of equations, we will use the substitution method to reduce the system to a single-variable quadratic equation. Here is the step-by-step solution.

**Step 1: Express one variable in terms of the other**
Take the linear equation \$x + y = 7\$ and solve for \$y\$:
\$y = 7 - x\$

**Step 2: Substitute into the quadratic equation**
Substitute \$y = 7 - x\$ into \$x^2 + y^2 = 25\$:
\$x^2 + (7 - x)^2 = 25\$

**Step 3: Expand and simplify**
Expand the squared term and combine like terms:
\$x^2 + (49 - 14x + x^2) = 25\$
\$2x^2 - 14x + 49 = 25\$
\$2x^2 - 14x + 24 = 0\$

**Step 4: Solve the quadratic equation**
Divide the entire equation by 2 to simplify:
\$x^2 - 7x + 12 = 0\$
Factor the quadratic:
\$(x - 3)(x - 4) = 0\$
Thus, \$x = 3\$ or \$x = 4\$.

**Step 5: Find the corresponding y-values**
If \$x = 3\$, then \$y = 7 - 3 = 4\$.
If \$x = 4\$, then \$y = 7 - 4 = 3\$.

**Final Answer**
The real solutions are \$(3, 4)\$ and \$(4, 3)\$.'''; 

void _HandleSubmit() {
  setState(() {
    _isSubmitted = true;
  });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold (
      backgroundColor: _panel,
      drawer: const SidebarDrawer(),
      body: SafeArea(
        child: Column(
          children: [
            const _Header(),
            Divider(color: _dark, thickness: 1, height: 1, ),
            Expanded(child: _isSubmitted ? _ChatScreen(teksResponse: _teksResponse) : const _HeroSection()),
            _InputText(
              handleSubmit: _HandleSubmit
            )
          ],
        )
      ),
    );
  }
}

class _Header extends StatelessWidget{
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.fromLTRB(18, 14, 18, 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            onPressed: () => Scaffold.of(context).openDrawer(),
            icon: Icon(Icons.menu, size: 26, color: _dark,),
          ),
          const Text(
            'Math AI',
            style: TextStyle(
              color: _dark,
            ),
          ),
          IconButton(
            onPressed: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute<void>(builder: (_) => const ProfileScreen()));
            }, 
            icon: Icon(Icons.person, color: _dark, size: 26,),
            style: ButtonStyle(

            ),
          )
        ],
      ),
    );
  }
}

class _HeroSection extends StatelessWidget{
  const _HeroSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('./assets/icons/math-icon.png', height: 80, width: 80),
          SizedBox(height: 16,),
          Text(
            'Math Assistant',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: _textPrimary
            ),
          ),
          SizedBox(height: 6,),
          Text('AI Student Assistant',
            style: TextStyle(
              fontSize: 12,
            ),
          )
        ],
      ),
    );
  }
}

class _ChatScreen extends StatelessWidget{
  const _ChatScreen({required this.teksResponse});
  final String teksResponse;
  
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsetsGeometry.all(18),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(6)),
                  color: const Color.fromARGB(255, 223, 223, 223)
                ),
                child: Text(
                  'Text Prompt'
                ),
              ),
            ],
          
          ),
          SizedBox(height: 16,),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [  
              Expanded(
                child: Text(
                  teksResponse,
                  style: const TextStyle(
                    fontSize: 13.5,
                    color: _dark,
                    height: 1.5
                  )
                )
              )
            ],
          )
        ],
    );
  }
}

class _InputText extends StatelessWidget{

  const _InputText({required this.handleSubmit});
  final VoidCallback handleSubmit;
  
  @override
  Widget build(Object context) {
    return Container(
      margin: EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: _border, width: 1),
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
      height: 100,
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(12, 0, 12, 0),
      child: Column(
        children: [
          TextField(
            decoration: InputDecoration(
              hintText: 'Tanya AI...',
              border: InputBorder.none,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: () {},
                icon: Icon(Icons.add)
              ),
              IconButton(
                onPressed: () {
                  handleSubmit();
                },
                icon: Icon(Icons.send, color: _dark),
                
              )
            ],
          )
        ],
      ),
    );
  }

  
}