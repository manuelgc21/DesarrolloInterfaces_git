import 'package:material_ui/material_ui.dart';

List <Color> _colorThemes = [
    _customColor,            
    Colors.blue,             
    Colors.teal,             
    Colors.yellow,           
    Colors.red,              
    Colors.orange,           
];     

Color _customColor = Color(0xFF3A339E);    

class AppTheme                                  
{   
    final int selectedColor;

    AppTheme({this.selectedColor = 0}) 
    : assert(selectedColor >= 0 && selectedColor <= _colorThemes.length-1, 'El color debe estar entre 0 y ${_colorThemes.length-1}');


    ThemeData theme()
    {                                
        return ThemeData(
            useMaterial3 : true,
            colorSchemeSeed: _colorThemes[selectedColor],
        );                     
    }                                           
}                                               


