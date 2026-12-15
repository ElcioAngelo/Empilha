{
  Empilha - alinhe os blocos caindo para formar linhas completas e ganhar pontos.
  Copyright (C) 2026 Elcio Angelo Negri

  This program is free software: you can redistribute it and/or modify
  it under the terms of the GNU General Public License as published by
  the Free Software Foundation, either version 3 of the License, or
  (at your option) any later version.

  This program is distributed in the hope that it will be useful,
  but WITHOUT ANY WARRANTY; without even the implied warranty of
  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
  GNU General Public License for more details.

  You should have received a copy of the GNU General Public License
  along with this program.  If not, see <https://www.gnu.org/licenses/>.
}

program Tetris;

uses Crt;

const 
    BoardHeight = 20; // Altura do tabuleiro
    BoardWidth = 10;   // Largura do tabuleiro

Type
    Tboard = array[1..BoardHeight, 1..BoardWidth] of Integer;

var
    GameOver: Boolean; // Variável para controlar o estado do jogo
    Board: Tboard; // Representação do tabuleiro do jogo


procedure RenderScreen();
var
    i, j: Integer;

begin
    // Renderiza o tabuleiro do jogo
    GotoXY(1,1);
    for i := 1 to BoardHeight do begin 
        Writeln('|');
        Write;
        for j := 1 to BoardWidth do
            if board[i,j] = 0 then
                Write('. ')
            else
                Write('[]');
        Write('|');
    end;
    for i := 1 to BoardWidth do
        Write('--');
    Writeln;
end;

procedure HandleInput();
begin 

end;

procedure InitializeGame();
var
    i, j: Integer;

begin

  ClrScr; 
  // Inicializa variáveis do jogo, como a posição das peças, pontuação, etc.
  GameOver := False;

  for i := 1 to BoardHeight do
    for j := 1 to BoardWidth do 
      Board[i, j] := 0; // Inicializa o tabuleiro com zeros (vazio)


  Board [20, 1] := 1;


end;

procedure UpdateGame();
begin

end;
procedure ShowGameOverMessage();
begin

end;

begin
  // Initialize game variables and settings
  InitializeGame();




  // Loop principal do jogo
  while not GameOver do
  begin

    // Lê a entrada do jogador (teclado, mouse) 
    HandleInput();

    // Atualiza o estado do jogo (movimento das peças, colisões, etc.)
    UpdateGame();

    // Renderiza a tela do jogo
    RenderScreen();

    Delay(100); // Aguarda um curto período de tempo antes da próxima iteração do loop
  end;

  // Mostrar a mensagem de fim de jogo. 
  ShowGameOverMessage();
end.