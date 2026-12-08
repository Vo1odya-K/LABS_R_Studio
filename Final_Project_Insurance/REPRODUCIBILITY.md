## Формування фінального звіту

Усі команди виконуються з кореневої директорії проєкту.

### HTML-звіт

```powershell
quarto render reports/report.qmd --to html
```

Результат: `reports/report.html`.

### PDF-звіт

Для формування PDF використовується Quarto Typst.

У конфігурації формату Typst встановлено:

```yaml
keep-typ: true
```

Спочатку необхідно виконати:

```powershell
quarto render reports/report.qmd --to typst
```

Якщо компілятор Typst повідомляє про вихід шляхів
до графіків за межі кореневої директорії,
необхідно виконати ручну компіляцію:

```powershell
quarto typst compile --root . reports/report.typ reports/report.pdf
```

Ця команда встановлює кореневою директорією
весь дослідницький проєкт.

Результат: `reports/report.pdf`.

### Формування презентації

```powershell
quarto render presentation/presentation.qmd --to revealjs
```

Результат: `presentation/presentation.html`.

Презентація містить інтерактивний графік Plotly
та нотатки доповідача.

### Перевірка фінальних матеріалів

```powershell
Get-Item reports/report.html,
         reports/report.pdf,
         presentation/presentation.html |
    Select-Object Name, Length, LastWriteTime
```

## Статус відтворюваності

У поточному середовищі перевірено:

- узгодженість залежностей renv;
- наявність основних файлів проєкту;
- повторне очищення початкових даних;
- повторне оцінювання моделі M3;
- збіг усіх десяти коефіцієнтів;
- збіг усіх робастних стандартних похибок HC3.

Повний незалежний запуск усіх етапів
на іншому комп'ютері не проводився.
