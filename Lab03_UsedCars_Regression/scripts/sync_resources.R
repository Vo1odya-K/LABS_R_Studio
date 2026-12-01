# Синхронізація ресурсів звіту та презентації.
# Запускати з кореневої папки проєкту.

source_figures <- "outputs/figures"
target_figures <- "reports/figures"

source_bibliography <- "references.bib"
target_bibliography <- "reports/references.bib"

# Перевірка наявності вихідних ресурсів
stopifnot(
  dir.exists(source_figures),
  file.exists(source_bibliography)
)

# Створення папки для графіків
dir.create(
  target_figures,
  recursive = TRUE,
  showWarnings = FALSE
)

# Пошук графіків
figure_files <- list.files(
  source_figures,
  pattern = "\\.png$",
  full.names = TRUE
)

stopifnot(length(figure_files) > 0)

# Копіювання графіків
copied_figures <- file.copy(
  from = figure_files,
  to = target_figures,
  overwrite = TRUE
)

# Копіювання бібліографії
copied_bibliography <- file.copy(
  from = source_bibliography,
  to = target_bibliography,
  overwrite = TRUE
)

# Перевірка успішності копіювання
stopifnot(
  all(copied_figures),
  copied_bibliography
)

# Перевірка ідентичності файлів
source_files <- c(
  figure_files,
  source_bibliography
)

target_files <- c(
  file.path(target_figures, basename(figure_files)),
  target_bibliography
)

stopifnot(
  identical(
    unname(tools::md5sum(source_files)),
    unname(tools::md5sum(target_files))
  )
)

cat("Синхронізацію успішно завершено.\n")
cat("Скопійовано графіків:", length(figure_files), "\n")
cat("Бібліографію оновлено: TRUE\n")
cat("Контрольні суми MD5 збігаються: TRUE\n")