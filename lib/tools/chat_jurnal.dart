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

class JournalSearchScreen extends StatefulWidget{
  const JournalSearchScreen({super.key});

  @override
  State<JournalSearchScreen> createState() => _JournalSearchScreenState();
}

class _JournalSearchScreenState extends State<JournalSearchScreen>{
  bool _isSubmitted = false;

  void _onChange() {    
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
          _isSubmitted = true;
        });
    });
  }

  void _onClose() {
    setState(() {
      _isSubmitted = false;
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
            Expanded(child: _isSubmitted ? _JournalResult(onClose: _onClose) : _JournalSearch(onChange: _onChange,))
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
            'Journal Search',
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

class _JournalSearch extends StatelessWidget{
  const _JournalSearch({required this.onChange});
  final VoidCallback onChange;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.all(18),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset('./assets/icons/journal-search-icon.png', height: 80, width: 80),
          SizedBox(height: 16,),
          Text(
            'Journal Search',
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
          ),
          SizedBox(
            height: 16,
          ),
          TextField(
            decoration: InputDecoration(
              hintText: 'Search Journal',
              border: ShapedInputBorder(shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.all(Radius.circular(100))), borderSide: BorderSide.none),
              prefixIcon: Icon(Icons.search, color: _dark, size: 21,),
              fillColor: _border,
              filled: true,
              
            ),
            onChanged: (value) {
              onChange();
            },
            
          )
        ],
      ),
    );
  }
}

class _JournalResult extends StatelessWidget{
  const _JournalResult({required this.onClose});
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Padding(padding: 
      EdgeInsetsGeometry.all(18),
      child: ListView(
        children: [
          TextField(
            decoration: InputDecoration(
              hintText: 'Search Journal',
              border: ShapedInputBorder(shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.all(Radius.circular(100))), borderSide: BorderSide.none),
              prefixIcon: Icon(Icons.search, color: _dark, size: 21,),
              fillColor: _border,
              filled: true,
              suffixIcon: IconButton(onPressed: () {onClose();}, icon: Icon(Icons.close, color: _dark,))
            ),
            
          ),
          SizedBox(height: 16,),
          Column(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Journal Name',
                    style: TextStyle(
                      color: _linkBlue,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Penulis, Penulis - Tahun - Penerbit',
                    style: TextStyle(
                      color: Colors.lightGreen,
                      fontSize: 12,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Donec vel tristique velit, in tincidunt risus. Quisque eget arcu tortor. Donec quis lorem convallis, dictum justo.',
                    style: TextStyle(
                      color: _textPrimary,
                      fontSize: 12,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.link, color: _linkBlue, size: 16,),
                      Text(
                        ' Dirujuk 19jt Kali',
                        style: TextStyle(
                          color: _linkBlue,
                          fontSize: 12,
                        ),
                      )
                    ],
                  )
                ],
              ),
              Divider(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Journal Name',
                    style: TextStyle(
                      color: _linkBlue,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Penulis, Penulis - Tahun - Penerbit',
                    style: TextStyle(
                      color: Colors.lightGreen,
                      fontSize: 12,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Donec vel tristique velit, in tincidunt risus. Quisque eget arcu tortor. Donec quis lorem convallis, dictum justo.',
                    style: TextStyle(
                      color: _textPrimary,
                      fontSize: 12,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.link, color: _linkBlue, size: 16,),
                      Text(
                        ' Dirujuk 19jt Kali',
                        style: TextStyle(
                          color: _linkBlue,
                          fontSize: 12,
                        ),
                      )
                    ],
                  )
                ],
              ),
              Divider(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Journal Name',
                    style: TextStyle(
                      color: _linkBlue,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Penulis, Penulis - Tahun - Penerbit',
                    style: TextStyle(
                      color: Colors.lightGreen,
                      fontSize: 12,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Donec vel tristique velit, in tincidunt risus. Quisque eget arcu tortor. Donec quis lorem convallis, dictum justo.',
                    style: TextStyle(
                      color: _textPrimary,
                      fontSize: 12,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.link, color: _linkBlue, size: 16,),
                      Text(
                        ' Dirujuk 19jt Kali',
                        style: TextStyle(
                          color: _linkBlue,
                          fontSize: 12,
                        ),
                      )
                    ],
                  )
                ],
              ),
              Divider(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Journal Name',
                    style: TextStyle(
                      color: _linkBlue,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Penulis, Penulis - Tahun - Penerbit',
                    style: TextStyle(
                      color: Colors.lightGreen,
                      fontSize: 12,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Donec vel tristique velit, in tincidunt risus. Quisque eget arcu tortor. Donec quis lorem convallis, dictum justo.',
                    style: TextStyle(
                      color: _textPrimary,
                      fontSize: 12,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.link, color: _linkBlue, size: 16,),
                      Text(
                        ' Dirujuk 19jt Kali',
                        style: TextStyle(
                          color: _linkBlue,
                          fontSize: 12,
                        ),
                      )
                    ],
                  )
                ],
              ),
              Divider(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Journal Name',
                    style: TextStyle(
                      color: _linkBlue,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Penulis, Penulis - Tahun - Penerbit',
                    style: TextStyle(
                      color: Colors.lightGreen,
                      fontSize: 12,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Lorem ipsum dolor sit amet, consectetur adipiscing elit. Donec vel tristique velit, in tincidunt risus. Quisque eget arcu tortor. Donec quis lorem convallis, dictum justo.',
                    style: TextStyle(
                      color: _textPrimary,
                      fontSize: 12,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.link, color: _linkBlue, size: 16,),
                      Text(
                        ' Dirujuk 19jt Kali',
                        style: TextStyle(
                          color: _linkBlue,
                          fontSize: 12,
                        ),
                      )
                    ],
                  )
                ],
              ),
              Divider(),
            ],
          )
        ],
      ),
    );
  }
}