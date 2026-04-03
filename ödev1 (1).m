x_degeri = input('Hesaplanacak x değerini girin: ');
terim_sayisi = input('Kullanılacak terim sayısını (n) girin: ');
taylor_toplami = 0;
for k = 0:(terim_sayisi - 1)
    guncel_terim = (x_degeri^k) / factorial(k);
    
   taylor_toplami = taylor_toplami + guncel_terim;
end

gercek_deger = exp(x_degeri);
fprintf('Taylor serisi ile hesaplanan yaklaşık değer: %.6f\n', taylor_toplami);
fprintf('MATLAB exp() fonksiyonu ile gerçek değer: %.6f\n', gercek_deger);
cizim_x = linspace(-5, 5, 100);

gercek_y = exp(cizim_x);
taylor_y = zeros(1, length(cizim_x));

for i = 1:length(cizim_x)
    gecici_toplam = 0;
    

    for k = 0:(terim_sayisi - 1)
        gecici_toplam = gecici_toplam + (cizim_x(i)^k) / factorial(k);
    end
    
    
    taylor_y(i) = gecici_toplam;
end
figure;

plot(cizim_x, gercek_y, 'b-', 'LineWidth', 2);
hold on;
plot(cizim_x, taylor_y, 'r--', 'LineWidth', 2);
xlabel('x Değerleri');
ylabel('f(x) = e^x');
title(sprintf('e^x Fonksiyonu ve %d Terimli Taylor Serisi Yaklaşımı', terim_sayisi));
legend('Gerçek e^x Eğrisi', 'Taylor Serisi Yaklaşımı', 'Location', 'best');
grid on;
hold off;