$pdf_mode = 5;
$xelatex = 'xelatex -interaction=nonstopmode -file-line-error -synctex=1 %O %S';
$aux_dir = 'build';
$out_dir = '.';
@default_files = ('main.tex');

add_cus_dep('acn', 'acr', 0, 'makeglossaries_acn');
sub makeglossaries_acn {
    my ($base_name, $path) = fileparse($_[0]);
    return system('makeindex', '-s', "$path$base_name.ist", '-t', "$path$base_name.alg", '-o', "$path$base_name.acr", "$path$base_name.acn");
}
