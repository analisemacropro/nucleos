# Relatório de Inflação (dezembro/2011)

.ipca_classes_2012 <- dplyr::lst(

  "monitorados" = c(
    7451, # Taxa de água e esgoto
    7482, # Gás de botijão
    7483, # Gás encanado
    7485, # Energia elétrica residencial
    7628, # Ônibus urbano
    7629, # Táxi
    7630, # Trem
    7631, # Ônibus intermunicipal
    7632, # Ônibus interestadual
    7635, # Metrô
    12410, # Transporte hidroviário
    7642, # Emplacamento e licença
    107653, # Multa
    7649, # Pedágio
    7657, # Gasolina
    7659, # Óleo diesel
    107657, # Gás veicular
    7662, # Produtos farmacêuticos
    7696, # Plano de saúde
    107668, # Jogos de azar
    7789, # Correio
    7790, # Telefone fixo
    7791 # Telefone público
  ),

  "servicos" = c(
    7432, # Alimentação fora do domicílio
    7448, # Aluguel residencial
    7449, # Condomínio
    7453, # Mudança
    107641, # Mão de obra (Reparos)
    7549, # Consertos e manutenção
    7634, # Passagem aérea
    7639, # Transporte escolar
    7643, # Seguro voluntário de veículo
    7647, # Conserto de automóvel;
    7648, # Estacionamento
    7650, # Lubrificação e lavagem
    7653, # Pintura de veículo
    107656, # Aluguel de veículo
    7685, # Médico
    7686, # Dentista
    12435, # Fisioterapeuta
    12436, # Psicólogo
    7690, # Serviços laboratoriais e hospitalares
    7715, # Costureira
    12421, # Manicure
    7719, # Cabeleireiro
    7720, # Empregado doméstico
    7721, # Depilação
    7724, # Despachante
    7727, # Serviço bancário
    7728, # Conselho de classe
    7731, # Cinema
    7732, # Ingresso para jogo
    7733, # Clube
    12424, # Tratamento de animais
    12425, # Locação de DVD
    12426, # Boate e danceteria
    7747, # Motel
    7753, # Hotel
    7756, # Excursão
    7763, # Revelação e cópia
    12427, # Cursos regulares
    7784, # Fotocópia
    107678, # Cursos diversos
    7792, # Telefone celular
    107688, # Acesso à internet
    12429, # Telefone com internet - pacote
    12430 # Tv por assinatura com internet
  ),

  "servicos_subjacente" = c(
    7432, # Alimentação fora do domicílio
    7448, # Aluguel residencial
    7449, # Condomínio
    7453, # Mudança
    7549, # Consertos e manutenção
    7639, # Transporte escolar
    7643, # Seguro voluntário de veículo
    7647, # Conserto de automóvel;
    7648, # Estacionamento
    7650, # Lubrificação e lavagem
    7653, # Pintura de veículo
    107656, # Aluguel de veículo
    7685, # Médico
    7686, # Dentista
    12435, # Fisioterapeuta
    12436, # Psicólogo
    7690, # Serviços laboratoriais e hospitalares
    7715, # Costureira
    12421, # Manicure
    7719, # Cabeleireiro
    7721, # Depilação
    7724, # Despachante
    7727, # Serviço bancário
    7728, # Conselho de classe
    7731, # Cinema
    7732, # Ingresso para jogo
    7733, # Clube
    12424, # Tratamento de animais
    12425, # Locação de DVD
    12426, # Boate e danceteria
    7747, # Motel
    7763, # Revelação e cópia
    7784 # Fotocópia
  ),

  "servicos_ex_subjacente" = servicos[!servicos %in% servicos_subjacente],

  # Serviços ex-passagem aérea: serviços sem o subitem mais volátil (RI jun/2024)
  "servicos_ex_passagem" = servicos[servicos != 7634],

  # Serviços intensivos em trabalho (boxe "Segmentação da Inflação de Serviços",
  # RI dez/2013; lista na nota 12 do RI jun/2024)
  "servicos_intensivos" = c(
    107641, # 2103042.Mão de obra
    7685, # 6201002.Médico
    7686, # 6201003.Dentista
    12435, # 6201007.Fisioterapeuta
    12436, # 6201010.Psicólogo
    7715, # 7101001.Costureira
    12421, # 7101005.Manicure
    7719, # 7101009.Cabeleireiro
    7720 # 7101010.Empregado doméstico
  ),

  # Intensivos em trabalho ex-domésticos: sem empregado doméstico e mão de obra,
  # que não fazem parte da inflação subjacente de serviços (RI jun/2024)
  "servicos_intensivos_ex_dom" = servicos_intensivos[!servicos_intensivos %in% c(7720, 107641)],

  "ex0" = c(
    7433, # Alimentação fora do domicílio
    7448, # Aluguel residencial
    7449, # Condomínio
    7453, # Mudança
    7454, # Reparos
    7461, # Artigos de limpeza
    7481, # Carvão vegetal
    7488, # Mobiliário
    7495, # Utensílios e enfeites
    7517, # Cama, mesa e banho
    7522, # Eletrodomésticos e equipamentos
    7541, # Tv, som e informática
    7549, # Consertos e manutenção
    7560, # Roupa masculina
    7572, # Roupa feminina
    7587, # Roupa infantil
    7605, # Calçados e acessórios
    7616, # Joias e bijuterias
    7621, # Tecidos e armarinho
    7634, # Passagem aérea
    7639, # Transporte escolar
    7641, # Automóvel novo
    7643, # Seguro voluntário de veículo
    7644, # Óleo lubrificante
    7645, # Acessórios e peças
    12411, # Pneu
    7647, # Conserto de automóvel
    7648, # Estacionamento
    7650, # Lubrificação e lavagem
    107654, # Automóvel usado
    7653, # Pintura de veículo
    107656, # Aluguel de veículo
    7654, # Motocicleta
    7658, # Etanol
    109464, # Produtos óticos
    7684, # Serviços médicos e dentários
    7690, # Serviços laboratoriais e hospitalares
    7698, # Higiene pessoal
    7715, # Costureira
    12421, # Manicure
    7719, # Cabeleireiro
    7720, # Empregado doméstico
    7721, # Depilação
    7724, # Despachante
    7727, # Serviço bancário
    7728, # Conselho de classe
    7731, # Cinema
    12423, # CD e DVD
    7732, # Ingresso para jogo
    7733, # Clube
    7735, # Instrumento musical
    12424, # Tratamento de animais
    7736, # Bicicleta
    107666, # Alimento para animais
    7738, # Brinquedo
    12425, # Locação de DVD
    12426, # Boate e danceteria
    7747, # Motel
    7753, # Hotel
    7756, # Excursão
    7759, # Cigarro
    7760, # Fotografia e filmagem
    12427, # Cursos regulares
    7777, # Leitura
    7782, # Papelaria
    107678, # Cursos diversos
    7792, # Telefone celular
    107688, # Acesso à internet
    7794, # Aparelho telefônico
    12429, # Telefone com internet - pacote
    12430 # TV por assinatura com internet
  ),

  "ex1" = c(
    7184, # Farinhas, féculas e massas
    7335, # Carnes e peixes industrializados
    7372, # Panificados
    7389, # Bebidas e infusões
    7401, # Enlatados e conservas
    7415, # Sal e condimentos
    7433, # Alimentação fora do domicílio
    7447, # Aluguel e taxas
    7454, # Reparos
    7461, # Artigos de limpeza
    7484, # Energia elétrica residencial
    7488, # Mobiliário
    7495, # Utensílios e enfeites
    7517, # Cama, mesa e banho
    7522, # Eletrodomésticos e equipamentos
    7541, # Tv, som e informática
    7549, # Consertos e manutenção
    7560, # Roupa masculina
    7572, # Roupa feminina
    7587, # Roupa infantil
    7605, # Calçados e acessórios
    7616, # Joias e bijuterias
    7621, # Tecidos e armarinho
    7627, # Transporte público
    7640, # Veículo próprio
    7662, # Produtos farmacêuticos
    109464, # Produtos óticos
    7684, # Serviços médicos e dentários
    7690, # Serviços laboratoriais e hospitalares
    7695, # Plano de saúde
    7698, # Higiene pessoal
    7714, # Serviços pessoais
    7730, # Recreação
    7758, # Fumo
    7760, # Fotografia e filmagem
    12427, # Cursos regulares
    7777, # Leitura
    7782, # Papelaria
    107678, # Cursos diversos
    7788 # Comunicação
  ),

  "ex2" = c(
    7335, # Carnes e peixes industrializados
    7372, # Panificados
    7389, # Bebidas e infusões
    7401, # Enlatados e conservas
    7433, # Alimentação fora do domicílio
    7448, # Aluguel residencial
    7449, # Condomínio
    7453, # Mudança
    7455, # Ferragens
    7456, # Material de eletricidade
    7457, # Material de pintura
    12433, # Vidro
    7459, # Tinta
    12398, # Revestimento de piso e parede
    107638, # Cimento
    107639, # Tijolo
    107640, # Material hidráulico
    107642, # Areia
    12399, # Telha
    7461, # Artigos de limpeza
    7481, # Carvão vegetal
    7488, # Mobiliário
    7495, # Utensílios e enfeites
    7517, # Cama, mesa e banho
    7549, # Consertos e manutenção
    7560, # Roupa masculina
    7572, # Roupa feminina
    7587, # Roupa infantil
    7605, # Calçados e acessórios
    7616, # Joias e bijuterias
    7621, # Tecidos e armarinho
    7639, # Transporte escolar
    7643, # Seguro voluntário de veículo
    7644, # Óleo lubrificante
    7645, # Acessórios e peças
    12411, # Pneu
    7647, # Conserto de automóvel
    7648, # Estacionamento
    7650, # Lubrificação e lavagem
    7653, # Pintura de veículo
    107656, # Aluguel de veículo
    7654, # Motocicleta
    109464, # Produtos óticos
    7684, # Serviços médicos e dentários
    7690, # Serviços laboratoriais e hospitalares
    7698, # Higiene pessoal
    7715, # Costureira
    12421, # Manicure
    7719, # Cabeleireiro
    7721, # Depilação
    7724, # Despachante
    7727, # Serviço bancário
    7728, # Conselho de classe
    7731, # Cinema
    12423, # CD e DVD
    7732, # Ingresso para jogo
    7733, # Clube
    7735, # Instrumento musical
    12424, # Tratamento de animais
    7736, # Bicicleta
    107666, # Alimento para animais
    7738, # Brinquedo
    12425, # Locação de DVD
    12426, # Boate e danceteria
    7747, # Motel
    7760, # Fotografia e filmagem
    7777, # Leitura
    7782, # Papelaria
    7794 # Aparelho telefônico
  ),

  "ex3" = c(
    7433, # Alimentação fora do domicílio
    7448, # Aluguel residencial
    7449, # Condomínio
    7453, # Mudança
    7455, # Ferragens
    7456, # Material de eletricidade
    7457, # Material de pintura
    12433, # Vidro
    7459, # Tinta
    12398, # Revestimento de piso e parede
    107638, # Cimento
    107639, # Tijolo
    107640, # Material hidráulico
    107642, # Areia
    12399, # Telha
    7461, # Artigos de limpeza
    7481, # Carvão vegetal
    7488, # Mobiliário
    7495, # Utensílios e enfeites
    7517, # Cama, mesa e banho
    7549, # Consertos e manutenção
    7560, # Roupa masculina
    7572, # Roupa feminina
    7587, # Roupa infantil
    7605, # Calçados e acessórios
    7616, # Joias e bijuterias
    7621, # Tecidos e armarinho
    7639, # Transporte escolar
    7643, # Seguro voluntário de veículo
    7644, # Óleo lubrificante
    7645, # Acessórios e peças
    12411, # Pneu
    7647, # Conserto de automóvel
    7648, # Estacionamento
    7650, # Lubrificação e lavagem
    7653, # Pintura de veículo
    107656, # Aluguel de veículo
    7654, # Motocicleta
    109464, # Produtos óticos
    7684, # Serviços médicos e dentários
    7690, # Serviços laboratoriais e hospitalares
    7698, # Higiene pessoal
    7715, # Costureira
    12421, # Manicure
    7719, # Cabeleireiro
    7721, # Depilação
    7724, # Despachante
    7727, # Serviço bancário
    7728, # Conselho de classe
    7731, # Cinema
    12423, # CD e DVD
    7732, # Ingresso para jogo
    7733, # Clube
    7735, # Instrumento musical
    12424, # Tratamento de animais
    7736, # Bicicleta
    107666, # Alimento para animais
    7738, # Brinquedo
    12425, # Locação de DVD
    12426, # Boate e danceteria
    7747, # Motel
    7760, # Fotografia e filmagem
    7777, # Leitura
    7782, # Papelaria
    7794 # Aparelho telefônico
  ),

  "smoothed" = c(
    7480, # Combustíveis (domésticos)
    7484, # Energia elétrica residencial
    7627, # Transporte público
    7656, # Combustíveis (veículos)
    7714, # Serviços pessoais
    7758, # Fumo
    12427, # Cursos regulares
    107678, # Cursos diversos
    7788 # Comunicação
  ),

  # Nota Técnica BCB nº 57 (dez/2025), seção 2.1.1, aplicada à estrutura 2012-2019
  # EX3 Serviços (ex "serviços subjacente"): componente de serviços do EX3
  "ex3_servicos" = servicos_subjacente,

  # EX3 Industriais (ex "industriais núcleo"): componente de bens industriais do EX3.
  # Os itens 7203.Fotografia e filmagem e 8103.Papelaria entram pelos subitens de
  # bens, pois Revelação e cópia e Fotocópia são serviços.
  "ex3_industriais" = c(
    7455, # 2103005.Ferragens
    7456, # 2103008.Material de eletricidade
    7457, # 2103009.Material de pintura
    12433, # 2103012.Vidro
    7459, # 2103014.Tinta
    12398, # 2103032.Revestimento de piso e parede
    107638, # 2103039.Cimento
    107639, # 2103040.Tijolo
    107640, # 2103041.Material hidráulico
    107642, # 2103048.Areia
    12399, # 2103055.Telha
    7461, # 2104.Artigos de limpeza
    7481, # 2201003.Carvão vegetal
    7488, # 3101.Mobiliário
    7495, # 3102.Utensílios e enfeites
    7517, # 3103.Cama, mesa e banho
    7560, # 4101.Roupa masculina
    7572, # 4102.Roupa feminina
    7587, # 4103.Roupa infantil
    7605, # 4201.Calçados e acessórios
    7616, # 4301.Joias e bijuterias
    7621, # 4401.Tecidos e armarinho
    7644, # 5102007.Óleo lubrificante
    7645, # 5102009.Acessórios e peças
    12411, # 5102010.Pneu
    7654, # 5102053.Motocicleta
    109464, # 6102.Produtos óticos
    7698, # 6301.Higiene pessoal
    12423, # 7201002.CD e DVD
    7735, # 7201010.Instrumento musical
    7736, # 7201019.Bicicleta
    107666, # 7201020.Alimento para animais
    7738, # 7201023.Brinquedo
    7761, # 7203001.Máquina fotográfica
    7777, # 8102.Leitura
    7783, # 8103001.Caderno
    7785, # 8103014.Artigos de papelaria
    7794 # 9101019.Aparelho telefônico
  ),

  # EX-FE (EX-Food and Energy): IPCA exceto 11.Alimentação no domicílio (salvo
  # bebidas alcoólicas), 22.Combustíveis e energia, 5102007.Óleo lubrificante e
  # 5104.Combustíveis (veículos). Vetor no nível hierárquico mais alto possível.
  "exfe" = c(
    7486, # 3.Artigos de residência
    7558, # 4.Vestuário
    7660, # 6.Saúde e cuidados pessoais
    7712, # 7.Despesas pessoais
    7766, # 8.Educação
    7786, # 9.Comunicação
    7432, # 12.Alimentação fora do domicílio
    7446, # 21.Encargos e manutenção
    7627, # 5101.Transporte público
    7641, # 5102001.Automóvel novo
    7642, # 5102004.Emplacamento e licença
    7643, # 5102005.Seguro voluntário de veículo
    107653, # 5102006.Multa
    7645, # 5102009.Acessórios e peças
    12411, # 5102010.Pneu
    7647, # 5102011.Conserto de automóvel
    7648, # 5102013.Estacionamento
    7649, # 5102015.Pedágio
    7650, # 5102019.Lubrificação e lavagem
    107654, # 5102020.Automóvel usado
    7653, # 5102037.Pintura de veículo
    107656, # 5102051.Aluguel de veículo
    7654, # 5102053.Motocicleta
    7396, # 1114084.Cerveja
    7397 # 1114085.Outras bebidas alcoólicas
  )

  # exclui_ex1 = c(7172, 7200, 7219, 7241, 7254, 7283,
  #                7303, 7349, 7356, 7384, 7480, 7656),
  #
  # exclui_ex2 = c(7172, 7184, 7200, 7219, 7241, 7254,
  #                7283, 7303, 7349, 7356, 7384, 7415,
  #                7521, 7641, 107654, 7658, 7758,
  #                servicos_ex_subjacente, monitorados),
  #
  # exclui_ex3 = c(7171, 7521, 7641, 107654, 7658, 7758,
  #                servicos_ex_subjacente, monitorados)

  )
