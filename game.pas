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

program Empilha;

uses Crt;

const 
    BoardHeight = 20; // Altura do tabuleiro
    BoardWidth = 10;   // Largura do tabuleiro

Type
    Tboard = array[1..BoardHeight, 1..BoardWidth] of Integer;

var
    GameOver: Boolean; // Variável para controlar o estado do jogo
    Board: Tboard; // Representação do tabuleiro do jogo
    BlockLine: Integer;
    BlockColumn: Integer;
    ScreenX: Integer;
    ScreenY: Integer;
    FallTimer: Integer; // Váriavel que controla o tempo de queda das peças. 
    FallSpeed: Integer; // Váriavel que controla a velocidade de queda das peças. 


function CanMoveTo(Line, Column: Integer): Boolean;
begin
    CanMoveTo := (Line >= 1) and (Line <= BoardHeight) and (Column >= 1) and (Column <= BoardWidth) and (Board[Line, Column] = 0);
end;

procedure BlockLanded();
begin
    Board[BlockLine, BlockColumn] := 1;

    BlockLine := 1;
    BlockColumn := BoardWidth div 2;

    if (Board[BlockLine, BlockColumn] <> 0) then
        GameOver := True;
end;


procedure RenderScreen();
var
    i, j: Integer;

begin
    // Renderiza o tabuleiro do jogo
    for i := 1 to BoardHeight do begin 
        GotoXY(ScreenX, ScreenY + i - 1);
        Write('|');
        for j := 1 to BoardWidth do
            if (i = BlockLine) and (j = BlockColumn) then
                Write('##')
            else if Board[i, j] <> 0 then
                Write('[]') 
            else
                Write('  ');
        Writeln('|');
    end;
    GotoXY(ScreenX, ScreenY + BoardHeight);
    Write('+');
    for i := 1 to BoardWidth do
        Write('--');
    Writeln('+');
end;

procedure HandleInput();
var 
    key: Char;
begin 
    if KeyPressed then begin
    
        key := ReadKey;
        case key of
            'a': if CanMoveTo(BlockLine, BlockColumn - 1) then
                    BlockColumn := BlockColumn - 1; // Mover peça para a esquerda
            'd': if CanMoveTo(BlockLine, BlockColumn + 1) then
                    BlockColumn := BlockColumn + 1; // Mover peça para a direita
            's': if CanMoveTo(BlockLine + 1, BlockColumn) then
                    BlockLine := BlockLine + 1; // Acelerar a queda da peça
            'w': ; // Rotacionar a peça
            'q': GameOver := True; // Sair do jogo
        end;
    end;
end;

procedure InitializeGame();
var
    i, j: Integer;
    middle: Integer;
begin
  ClrScr; 
  CursorOff; // Desativa o cursor para uma melhor experiência visual

  ScreenX := (WindMaxX - BoardWidth * 2) div 2;
  ScreenY := (WindMaxY - BoardHeight) div 2;



  // Inicializa variáveis do jogo, como a posição das peças, pontuação, etc.
  GameOver := False;
  middle := BoardWidth div 2;
  FallSpeed := 10;
  FallTimer := 0;
  BlockLine := 1;
  BlockColumn := middle;

  for i := 1 to BoardHeight do
    for j := 1 to BoardWidth do 
      Board[i, j] := 0; 


  Board [20, 1] := 1;


end;

procedure UpdateGame();

begin
    if FallTimer >= FallSpeed then begin
        if CanMoveTo(BlockLine + 1, BlockColumn) then
            BlockLine := BlockLine + 1
        else
            BlockLanded();
            FallTimer := 0;
    end;
    FallTimer := FallTimer + 1; 


    if isLineFull(BlockLine) then begin
        for var i := BlockLine downto 2 do
            for var j := 1 to BoardWidth do
                Board[i, j] := Board[i - 1, j];
end;

procedure ShowGameOverMessage();
begin

end;


function isLineFull(Line: Integer): Boolean;
var
    Column: Integer;
begin
    isLineFull := True;
    for Column := 1 to BoardWidth do
        if Board[Line, Column] = 0 then
        begin    
            isLineFull := False;
            Break; // Interrompe o loop ao encontrar uma célula vazia.
        end;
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

    Delay(20); // Aguarda um curto período de tempo antes da próxima iteração do loop
  end;

  // Mostrar a mensagem de fim de jogo. 
  ShowGameOverMessage();

  CursorOn; // Reativa o cursor antes de sair do programa.
end.