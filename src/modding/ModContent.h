#pragma once

// Модули, ресурсы и звуки из списков *.lst включённых модов. Зовётся при загрузке
// игры после common, cabines и trucks и до ProcessLink - там, где их грузил
// KoTR_ResourceLoader, - чтобы ссылки на имена из этих модулей разрешились вместе
void LoadModContent();
