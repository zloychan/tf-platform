# Runbook

## Error: Invalid for_each argument

- **Which two disagreed:** code and state
- **What it was:** Terraform требовались ключи обеих привязок
  на этапе plan, но имя группы подрядчиков генерировалось
  только во время apply.
- **The fix:** Задали статические ключи leads и contractors
  в карте. Имена групп передали как значения.
  После применения повторный план был пуст.
- **What would have made it worse:** Создать random_pet
  отдельно через -target и оставить прежний код.
  При развёртывании с нуля ошибка повторилась бы.
