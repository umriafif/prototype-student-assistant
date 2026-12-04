import 'package:flutter/material.dart';

import '../profile.dart';
import '../widgets/sidebar.dart';

const Color _panel = Color(0xFFFFFFFF);
const Color _border = Color(0xFFE8E8EA);
const Color _dark = Color(0xFF1C1C1E);
const Color _searchBg = Color(0xFFEEEBF5);
const Color _placeholderGrey = Color(0xFF8E8E93);
const Color _linkBlue = Color(0xFF8AC0FF);
const Color _textPrimary = Color(0xFF1D1B20);

class SummarizeScreen extends StatefulWidget{
  const SummarizeScreen({super.key});

  @override
  State<SummarizeScreen> createState() => _ChatSumarizeState();
}

class _ChatSumarizeState extends State<SummarizeScreen>{
  bool _isSubmitted = false;

  void _handleSubmit() {
    setState(() {
      _isSubmitted = !_isSubmitted;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _panel,
      drawer: SidebarDrawer(),
      body: SafeArea(
        child: Column(
          children: [
            _Header(),
            Divider(color: _dark, height: 1, thickness: 1),
            Expanded(child: 
              ListView(
                padding: EdgeInsets.all(18),
                children: [
                  const _SummarizeDefault(),
                  SizedBox(height: 16,),
                  _isSubmitted ? _SummarizeResultView(onTryAgain: _handleSubmit) : _ButtonSummarize(onSubmitted: _handleSubmit)
                ],
              )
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
            'Summarizer',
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

class _SummarizeDefault extends StatelessWidget{
  const _SummarizeDefault();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("AI Summarizer", 
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18
          ),
        ),
        Text("Masukkan Teks Yang Akan Diringkaas", 
          style: TextStyle(
            fontWeight: FontWeight.normal,
            fontSize: 12
          ),
        ),
        SizedBox(
          height: 16,
        ),
        Container(
          padding: EdgeInsets.fromLTRB(21, 8, 21, 16),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: _panel,
            borderRadius: BorderRadius.all(Radius.circular(12)),
            border: Border.all(color: _dark, width: 1)
          ),
          child: Column(
            children: [
              TextField(

                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: "Enter or Paste your text..."
                ),
              ),
              SizedBox(
                height: 18,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextButton(
                    onPressed: () {
                      
                    }, 
                    style: 
                      ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 225, 225, 225),
                        shape: BeveledRectangleBorder(borderRadius: BorderRadiusGeometry.all(Radius.circular(4)))
                        
                      ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(Icons.upload, color: _dark,),
                        Text("Upload File", style: TextStyle(color: _dark),)
                      ],
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      
                    }, 
                    style: 
                      ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 225, 225, 225),
                        shape: BeveledRectangleBorder(borderRadius: BorderRadiusGeometry.all(Radius.circular(4)))
                        
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("English", style: TextStyle(color: _dark)),
                        Icon(Icons.keyboard_arrow_down, color: _dark,)
                  
                      ],
                    ),
                  )
                ],
              )
            ],
          ),
        ),
        SizedBox(
          height: 8,
        ),
        Text("0/5000 Kata", 
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold
          ),
        )   
      ],
    );
  }
}

class _SummarizeResultView extends StatelessWidget {
  const _SummarizeResultView({
    required this.onTryAgain,
  });

  final VoidCallback onTryAgain;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Hasil',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: _dark,
          ),
        ),
        const SizedBox(height: 16),

        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: const Color(0xFFE5E5EA), width: 1.2),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Badge / Highlight "Summarizing Tool"
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF3DC),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  'Summarizing Tool',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: _dark,
                  ),
                ),
              ),
              const SizedBox(height: 12),
                Text(
                  'Hasil ringkasan dari teks yang dimasukkan akan ditampilkan di sini. Anda dapat menyalin hasilnya atau mencoba lagi dengan teks yang berbeda.',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Color(0xFF2C3E50),
                    height: 1.45,
                  ),
                ),
            ],
          ),
        ),

        const SizedBox(height: 18),

        // Action Buttons
        Row(
          children: [
            OutlinedButton(
              onPressed: onTryAgain,
              style: OutlinedButton.styleFrom(
                backgroundColor: const Color(0xFFEFEFF4),
                foregroundColor: _dark,
                side: BorderSide.none,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Try Again',
                style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w500),
              ),
            ),
            const SizedBox(width: 10),
            ElevatedButton.icon(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF2B2B2B),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 0,
              ),
              icon: const Icon(Icons.filter_none_outlined, size: 16),
              label: const Text(
                'Copy',
                style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w500),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ButtonSummarize extends StatelessWidget {
  const _ButtonSummarize({required this.onSubmitted});
  final VoidCallback onSubmitted;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(8),
          child: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Text(
              'Clear',
              style: TextStyle(
                fontSize: 14,
                color: _dark,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        ElevatedButton.icon(
          onPressed: onSubmitted,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2B2B2B),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 10,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            elevation: 0,
          ),
          icon: const Icon(Icons.bolt, size: 18),
          label: const Text(
            'Summarize',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }
}