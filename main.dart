
import 'dart:io';

List<String> nomes = ['Manuela'];
List<int> telefones = [61991487447];
List<String> gmail = ['manufrzao15@gmail.com'];
List<String> historico = [];


void main() {
while(true) {
print ('Escolha as opções da AGENDA DE CONTATO');
 print('1-adicionar contato');
 print('2-listar contato');
 print('3-editar contato ');
 print('4-remover contato');
 print('5-buscar contato ');
 print('6-estatistica');
print ('7-historico');
 print('8-sair');

String opcao = stdin.readLineSync() ?? '';

switch(opcao){
case '1':
adicionarContato();
break;
case '2':
listarContato();
break;
case '3':
editarContato();
break;
case '4':
removerContato();
break;
case '5':
buscarContato();
break;
case '6':
estatisticas();
break;
case '7':
listarHistorico();
case '8':
print ('Ate logo');
 return;
default:
print('opção inválida, tente novamente');
}
}

}


bool indiceValido(int i){
 return (i>=0 && i< nomes.length);
}
void listarcontato(){
 if(nomes.isEmpty){
 print('Não possui contatos a ser listados');
 }
 for(int i = 0; i < nomes.length; i++){
 print('$i - ${nomes[i]} | ${telefones[i]} | ${gmail[i]}');
 }
 }


void editarContato() {
 listarcontato();


 stdout.write('Digite o índice do contato: ');
 int? indice = int.tryParse(stdin.readLineSync() ?? '');


 if (indice == null || !indiceValido(indice)) {
 print('Índice inválido.');
 return;
 }


 stdout.write('Novo nome: ');
 nomes[indice] = stdin.readLineSync() ?? '';


 stdout.write('Novo telefone: ');
 telefones[indice] = stdin.readLineSync() ?? '';


 stdout.write('Novo email: ');
 gmail[indice] = stdin.readLineSync() ?? '';


criarHistorico(Acao.editar, nomes[indice]);


 print('Contato editado com sucesso!');
}


void removerContato() {
 listarcontato();


 stdout.write('Digite o índice do contato para remover: ');
 int? indice = int.tryParse(stdin.readLineSync() ?? '');


 if (indice == null || !indiceValido(indice)) {
 print('Índice inválido.');
 return;
 }
 stdout.write('remover contato ${nomes[indice]}? (s/n): ');
 String resposta = (stdin.readLineSync() ?? '').toLowerCase();


 if (resposta != 's') {
 nomes.removeAt(indice);
 telefones.removeAt(indice);
gmail.removeAt(indice);
 criarHistorico(
 Acao.remover, nomes[indice]
 );


 print('Contato removido com sucesso!');


 }
 else {
 print('Remoção cancelada.');
 }


}


enum Acao { criar, editar, remover, listar }
criarHistorico(Acao acao, String nome){
 historico.add(' $acao $nome');
}


void listarHistorico(){
 if(historico.isEmpty){
 print('Não possui histórico');
 }
 for(int i = 0; i < historico.length; i++){
 print('$i - ${historico[i]}');
 }
}


String validarEmail(String gmail){
 bool gmailValido = false;
 while(!gmail){


 if (RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(gmail)){
 emailValido = true;
 } else {
 print('email inválido');
 gmail = stdin.readLineSync() ?? '';
 continue;
 }
 }
 return gmail;
}


void criarContato(){


String nome = validarNome();


if(evitarDuplicado(nome)){
 return;}


 stdout.write('telefone: ');
 String telefones = stdin.readLineSync() ?? '';
 telefones = validarTelefone();


 stdout.write('email: ');
 String email = stdin.readLineSync() ?? '';
 email = validarGmail(gmail);


nomes.add(nome);
telefones.add(telefones);
gmail.add(gmail);
criarHistorico(
 Acao.criar, nome
 );


print('contato adicionado');


}
String validarTelefone() {
 while (true) {
 stdout.write('telefone (10 ou 11 números): ');
 String telefone = stdin.readLineSync() ?? '';


 if (RegExp(r'^\d{10,11}$').hasMatch(telefone)) {
 return telefone;
 } else {
 print('**telefone inválido**');
 }
 }
}


void buscarcontatos(){
 stdout.write('buscar nome: ');
 String busca = (stdin.readLineSync() ?? '').toLowerCase();
 bool encontrado = false;
 for(int i = 0; i < nomes.length; i++){
 if(nomes[i].toLowerCase().contains(busca)){
 print('$i - ${nomes[i]} | ${telefones[i]} | ${gmail[i]}');
 encontrado = true;


 }
 }
 if(encontrado == false){
 print('não encontrado');
 }


}
String validarNome(){
 while(true){
 stdout.write('nome: ');
 String nome = stdin.readLineSync() ?? '';


 if(nome.trim().isEmpty){
 print('**nome inválido**');
 continue;
 }
 return nome;
 }
}
bool evitarDuplicado(String nome){
 for(int i = 0; i < nomes.length; i++){
 if(nomes[i].toLowerCase() == nome.toLowerCase()){
 print('nome já existente');
 return true;
 }
 }
 return false;
}
void estatisticas(){
 int comGmail = 0;
 String maisLongo = '';
 for(int i = 0; i < nomes.length; i++){
 if(gmail[i].isNotEmpty){
 comEmail++;
 }
 if(nomes[i].length > maisLongo.length){
 maisLongo = nomes[i];
 }
 }
 print('Total de contatos: ${nomes.length}');
 print('Contatos com email: $comGmail');
 print('contato com nome mais longo: $maisLongo');
}






















