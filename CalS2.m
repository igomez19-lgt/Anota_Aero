
function [T,S2f,b,p,Fr] = CalS2(Cat,L,z,Vo,S1)

% CalS2
% -------------------------------------------------------------------------
% Calcula o fator S2 da NBR 6123 por meio de um procedimento iterativo,
% considerando a dependência entre a velocidade média do vento e o intervalo
% de tempo de aplicação da carga.
%
% O algoritmo determina iterativamente o tempo característico T, utilizado
% para interpolar os coeficientes b, p e Fr correspondentes à categoria de
% rugosidade do terreno. A convergência é obtida quando a variação relativa
% entre duas estimativas consecutivas de S2 é inferior a 10^-4.
%
% ENTRADAS
% -------------------------------------------------------------------------
% Cat : Categoria de rugosidade do terreno (1 a 5), conforme a NBR 6123.
%
% L   : Maior dimensão da superfície frontal da edificação (m).
%
% z   : Altura do ponto de análise em relação ao terreno (m).
%
% Vo  : Velocidade básica do vento (m/s).
%
% S1  : Fator topográfico.
%
% SAÍDAS
% -------------------------------------------------------------------------
% T   : Intervalo de tempo (s) associado à velocidade média do vento.
%
% S2f : Valor final do fator S2 após a convergência do processo iterativo.
%
% b   : Coeficiente b interpolado para o intervalo de tempo T.
%
% p   : Expoente p interpolado para o intervalo de tempo T.
%
% Fr  : Fator de rajada Fr interpolado para o intervalo de tempo T.
%
% REFERÊNCIA
% -------------------------------------------------------------------------
% ABNT NBR 6123 – Forças devidas ao vento em edificações.
% Apêndice A – Determinação do intervalo de tempo para a velocidade média
% do vento.


        t=[3,5,10,15,20,30,45,60,120,300,600,3600];
        Fri=[1 0.98 0.95 0.93 .9 0.87 0.84 0.82 0.77 0.72 0.69 0.65];
    
        switch Cat
            case 1
                bi=[1.1 1.11 1.12 1.13 1.14 1.15 1.16 1.17 1.19 1.21 1.23 1.25];
                pi=[0.06 0.065 0.07 0.075 0.075 0.08 0.085 0.085 0.09 0.095 0.095 0.1];
            case 2
                 bi=[1.00 1.00 1.00 1.00 1.00 1.00 1.00 1.00 1.00 1.00 1.00 1.00];
                 pi=[0.085 0.09 0.105 0.11 0.115 0.12 0.125 0.135 0.145 0.15 0.16];
            case 3
                bi=[0.94,0.94,0.93,0.92,0.92,0.91,0.9,0.9,0.89,0.87,0.86,0.85];
                pi=[0.1 0.105 0.115 0.125 0.13 0.14 0.145 0.15 0.16 0.175 0.185 0.2];
             case 4
                bi=[0.86 0.85 0.84 0.83 0.83 0.82 0.7 0.79 0.76 0.73 0.71 0.68];
                pi=[0.12 0.125 0.135 0.145 0.15 0.16 0.17 0.175 0.195 0.215 0.23 0.25];
            case 5
                  bi=[0.74 0.73 0.70 0.69 0.67 0.67 0.64 0.62 0.58 0.53 0.50 0.44];
                  pi=[0.15 0.16 0.175 0.185 0.19 0.205 0.22 0.23 0.255 0.285 0.31 0.35];
        end

        Err=1;
        
         b=interp1(t,bi,10);
         p=interp1(t,pi,10);
         Fr=interp1(t,Fri,10);
         
        S2i=b*Fr*(z/10).^p;  
         
        while Err>1e-4
            
        Vti=S1*S2i*Vo;
        T=7.5*L/Vti; %Tempo de aplicação da força NBR-6123 A.2
        
        b=interp1(t,bi,T);
        p=interp1(t,pi,T);
        Fr=interp1(t,Fri,T);

        S2f=b*Fr*(z/10).^p;
         
        Err=abs(S2i-S2f)/S2f;
        S2i=S2f;
        
        end   
end
