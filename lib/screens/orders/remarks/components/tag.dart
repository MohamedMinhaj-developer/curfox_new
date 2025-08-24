import 'package:flutter/material.dart';

class RemarkTag extends StatefulWidget {
  const RemarkTag({Key? key, required this.text, required this.color, required this.selectedTags, required this.setSelectedTags, this.displayTag = false}) : super(key: key);
  final String text;
  final Color color;
  final List<String> selectedTags;
  final dynamic setSelectedTags;
  final bool displayTag;

  @override
  _RemarkTagState createState() => _RemarkTagState();
}

class _RemarkTagState extends State<RemarkTag> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (widget.setSelectedTags != null) {
          if (widget.selectedTags.contains(widget.text))
            widget.selectedTags.remove(widget.text);
          else
            widget.selectedTags.add(widget.text);
          widget.setSelectedTags(widget.selectedTags);
        }
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 250),
        padding: EdgeInsets.fromLTRB(15, 7, 15, 7),
        decoration: BoxDecoration(
          color: widget.selectedTags.contains(widget.text) || widget.displayTag ? widget.color : widget.color.withOpacity(0.65),
          borderRadius: BorderRadius.circular(3),
        ),
        child: Text(
          widget.text,
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
