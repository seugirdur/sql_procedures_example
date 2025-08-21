-- 1) Mãe > 50 anos E filhos/filhas > 17 anos. Colunas: esposa, filho, filha, cidade

SELECT
  esp.Depe_nm_Dependente   AS nome_esposa,
  esp.Depe_dt_Nascimento   AS nasc_esposa,
  filh.Depe_nm_Dependente  AS nome_filho,
  filh.Depe_dt_Nascimento  AS nasc_filho,
  filhA.Depe_nm_Dependente AS nome_filha,
  filhA.Depe_dt_Nascimento AS nasc_filha,
  e.Empr_nm_Cidade         AS cidade
FROM empregado e
JOIN dependente esp   ON esp.Empr_cd_Empregado = e.Empr_cd_Empregado AND esp.Pare_cd_Parentesco = 99
JOIN dependente filh  ON filh.Empr_cd_Empregado = e.Empr_cd_Empregado AND filh.Pare_cd_Parentesco = 1
JOIN dependente filhA ON filhA.Empr_cd_Empregado = e.Empr_cd_Empregado AND filhA.Pare_cd_Parentesco = 2
WHERE TIMESTAMPDIFF(YEAR, esp.Depe_dt_Nascimento,  CURDATE()) > 50
  AND (TIMESTAMPDIFF(YEAR, filh.Depe_dt_Nascimento, CURDATE()) > 17  
  OR TIMESTAMPDIFF(YEAR, filhA.Depe_dt_Nascimento, CURDATE()) > 17);
  
  -- 2) Mãe 20–34 anos E filhos/filhas < 5 anos. Colunas: esposa, filho, filha, endereço
SELECT
  esp.Depe_nm_Dependente   AS nome_esposa,
  esp.Depe_dt_Nascimento   AS nasc_esposa,
  filh.Depe_nm_Dependente  AS nome_filho,
  filh.Depe_dt_Nascimento  AS nasc_filho,
  filhA.Depe_nm_Dependente AS nome_filha,
  filhA.Depe_dt_Nascimento AS nasc_filha,
  e.Empr_ds_Endereco       AS endereco
FROM empregado e
JOIN dependente esp   ON esp.Empr_cd_Empregado = e.Empr_cd_Empregado AND esp.Pare_cd_Parentesco = 99
JOIN dependente filh  ON filh.Empr_cd_Empregado = e.Empr_cd_Empregado AND filh.Pare_cd_Parentesco = 1
JOIN dependente filhA ON filhA.Empr_cd_Empregado = e.Empr_cd_Empregado AND filhA.Pare_cd_Parentesco = 2
WHERE TIMESTAMPDIFF(YEAR, esp.Depe_dt_Nascimento,  CURDATE()) BETWEEN 20 AND 34
   AND (TIMESTAMPDIFF(YEAR, filh.Depe_dt_Nascimento, CURDATE())  <= 5
   OR TIMESTAMPDIFF(YEAR, filhA.Depe_dt_Nascimento, CURDATE()) <= 5);
   
-- 3) Mãe 35–49 anos, esposas, e filhos/filhas < 12 anos. Colunas: esposa, filho, filha, estado
   SELECT
  esp.Depe_nm_Dependente   AS nome_esposa,
  esp.Depe_dt_Nascimento   AS nasc_esposa,
  filh.Depe_nm_Dependente  AS nome_filho,
  filh.Depe_dt_Nascimento  AS nasc_filho,
  filhA.Depe_nm_Dependente AS nome_filha,
  filhA.Depe_dt_Nascimento AS nasc_filha,
  e.Empr_nm_Estado         AS estado
FROM empregado e
JOIN dependente esp   ON esp.Empr_cd_Empregado = e.Empr_cd_Empregado AND esp.Pare_cd_Parentesco = 99
JOIN dependente filh  ON filh.Empr_cd_Empregado = e.Empr_cd_Empregado AND filh.Pare_cd_Parentesco = 1
JOIN dependente filhA ON filhA.Empr_cd_Empregado = e.Empr_cd_Empregado AND filhA.Pare_cd_Parentesco = 2
WHERE TIMESTAMPDIFF(YEAR, esp.Depe_dt_Nascimento,  CURDATE()) BETWEEN 35 AND 49
  AND (TIMESTAMPDIFF(YEAR, filh.Depe_dt_Nascimento, CURDATE())  <= 12
  OR TIMESTAMPDIFF(YEAR, filhA.Depe_dt_Nascimento, CURDATE()) <= 12);
   
   
   
   -- 4) Empregado, esposa 35–49 anos, e filhos/filhas > 12 anos. Colunas: empregado, esposa, filho, filha, código
SELECT
  e.Empr_nm_Empregado      AS nome_empregado,
  e.Empr_dt_Nascimento     AS nasc_empregado,
  esp.Depe_nm_Dependente   AS nome_esposa,
  esp.Depe_dt_Nascimento   AS nasc_esposa,
  filh.Depe_nm_Dependente  AS nome_filho,
  filh.Depe_dt_Nascimento  AS nasc_filho,
  filhA.Depe_nm_Dependente AS nome_filha,
  filhA.Depe_dt_Nascimento AS nasc_filha,
  e.Empr_cd_Empregado      AS codigo_empregado
FROM empregado e
JOIN dependente esp   ON esp.Empr_cd_Empregado = e.Empr_cd_Empregado AND esp.Pare_cd_Parentesco = 99
JOIN dependente filh  ON filh.Empr_cd_Empregado = e.Empr_cd_Empregado AND filh.Pare_cd_Parentesco = 1
JOIN dependente filhA ON filhA.Empr_cd_Empregado = e.Empr_cd_Empregado AND filhA.Pare_cd_Parentesco = 2
WHERE TIMESTAMPDIFF(YEAR, esp.Depe_dt_Nascimento,  CURDATE()) BETWEEN 35 AND 49
  AND (TIMESTAMPDIFF(YEAR, filh.Depe_dt_Nascimento, CURDATE())  >= 12
  OR TIMESTAMPDIFF(YEAR, filhA.Depe_dt_Nascimento, CURDATE()) > 12);
  
  
  -- 5) Empregado > 50 anos, esposa e filhos/filhas < 17 anos. Colunas: empregado, esposa, filho, filha, cidade
SELECT
  e.Empr_nm_Empregado      AS nome_empregado,
  e.Empr_dt_Nascimento     AS nasc_empregado,
  esp.Depe_nm_Dependente   AS nome_esposa,
  esp.Depe_dt_Nascimento   AS nasc_esposa,
  filh.Depe_nm_Dependente  AS nome_filho,
  filh.Depe_dt_Nascimento  AS nasc_filho,
  filhA.Depe_nm_Dependente AS nome_filha,
  filhA.Depe_dt_Nascimento AS nasc_filha,
  e.Empr_nm_Cidade         AS cidade
FROM empregado e
JOIN dependente esp   ON esp.Empr_cd_Empregado = e.Empr_cd_Empregado AND esp.Pare_cd_Parentesco = 99
JOIN dependente filh  ON filh.Empr_cd_Empregado = e.Empr_cd_Empregado AND filh.Pare_cd_Parentesco = 1
JOIN dependente filhA ON filhA.Empr_cd_Empregado = e.Empr_cd_Empregado AND filhA.Pare_cd_Parentesco = 2
WHERE TIMESTAMPDIFF(YEAR, e.Empr_dt_Nascimento,   CURDATE()) > 50
  AND ( TIMESTAMPDIFF(YEAR, filh.Depe_dt_Nascimento, CURDATE())  <= 17
  OR TIMESTAMPDIFF(YEAR, filhA.Depe_dt_Nascimento, CURDATE()) <= 17);
  
  
  -- 6) Empregados 20–34 anos, esposas e filhos/filhas > 5 anos. Colunas: empregado, esposa, filhos, filhas
  SELECT
  e.Empr_nm_Empregado      AS nome_empregado,
  esp.Depe_nm_Dependente   AS nome_esposa,
  esp.Depe_dt_Nascimento   AS nasc_esposa,
  filh.Depe_nm_Dependente  AS nome_filho,
  filh.Depe_dt_Nascimento  AS nasc_filho,
  filhA.Depe_nm_Dependente AS nome_filha,
  filhA.Depe_dt_Nascimento AS nasc_filha
FROM empregado e
JOIN dependente esp   ON esp.Empr_cd_Empregado = e.Empr_cd_Empregado AND esp.Pare_cd_Parentesco = 99
JOIN dependente filh  ON filh.Empr_cd_Empregado = e.Empr_cd_Empregado AND filh.Pare_cd_Parentesco = 1
JOIN dependente filhA ON filhA.Empr_cd_Empregado = e.Empr_cd_Empregado AND filhA.Pare_cd_Parentesco = 2
WHERE TIMESTAMPDIFF(YEAR, e.Empr_dt_Nascimento,    CURDATE()) BETWEEN 20 AND 34
  AND TIMESTAMPDIFF(YEAR, esp.Depe_dt_Nascimento,  CURDATE()) > 5
  AND (TIMESTAMPDIFF(YEAR, filh.Depe_dt_Nascimento, CURDATE()) > 5
  OR  TIMESTAMPDIFF(YEAR, filhA.Depe_dt_Nascimento, CURDATE()) > 5);
  
  
  
  DELIMITER $$

-- 7) Atualiza ano de nascimento do EMPREGADO (por código)
CREATE PROCEDURE AtualizaAnoEmpregado(IN p_empr CHAR(8), IN p_ano INT)
BEGIN
  UPDATE empregado
  SET Empr_dt_Nascimento = STR_TO_DATE(CONCAT(p_ano, DATE_FORMAT(Empr_dt_Nascimento, '-%m-%d')), '%Y-%m-%d')
  WHERE Empr_cd_Empregado = p_empr;
END$$

-- 8) Atualiza ano de nascimento da ESPOSA (dependente Pare=99) de um empregado
CREATE PROCEDURE AtualizaAnoEsposa(IN p_empr CHAR(8), IN p_ano INT)
BEGIN
  UPDATE dependente
  SET Depe_dt_Nascimento = STR_TO_DATE(CONCAT(p_ano, DATE_FORMAT(Depe_dt_Nascimento, '-%m-%d')), '%Y-%m-%d')
  WHERE Empr_cd_Empregado = p_empr AND Pare_cd_Parentesco = 99;
END$$

-- 9) Atualiza ano de nascimento do FILHO (Pare=1) de um empregado
CREATE PROCEDURE AtualizaAnoFilho(IN p_empr CHAR(8), IN p_ano INT)
BEGIN
  UPDATE dependente
  SET Depe_dt_Nascimento = STR_TO_DATE(CONCAT(p_ano, DATE_FORMAT(Depe_dt_Nascimento, '-%m-%d')), '%Y-%m-%d')
  WHERE Empr_cd_Empregado = p_empr AND Pare_cd_Parentesco = 1;
END$$

-- 10) Atualiza ano de nascimento da FILHA (Pare=2) de um empregado
CREATE PROCEDURE AtualizaAnoFilha(IN p_empr CHAR(8), IN p_ano INT)
BEGIN
  UPDATE dependente
  SET Depe_dt_Nascimento = STR_TO_DATE(CONCAT(p_ano, DATE_FORMAT(Depe_dt_Nascimento, '-%m-%d')), '%Y-%m-%d')
  WHERE Empr_cd_Empregado = p_empr AND Pare_cd_Parentesco = 2;
END$$

DELIMITER ;


-- 7) Empregados: 1..9 -> 1992,1987,1982,1977,1972,1967,1962,1957,1952
CALL AtualizaAnoEmpregado('1', 1992);
CALL AtualizaAnoEmpregado('2', 1987);
CALL AtualizaAnoEmpregado('3', 1982);
CALL AtualizaAnoEmpregado('4', 1977);
CALL AtualizaAnoEmpregado('5', 1972);
CALL AtualizaAnoEmpregado('6', 1967);
CALL AtualizaAnoEmpregado('7', 1962);
CALL AtualizaAnoEmpregado('8', 1957);
CALL AtualizaAnoEmpregado('9', 1952);

-- 8) Esposas: 1..9 -> 1953,1956,1959,1973,1976,1979,1983,1986,1989
CALL AtualizaAnoEsposa('1', 1953);
CALL AtualizaAnoEsposa('2', 1956);
CALL AtualizaAnoEsposa('3', 1959);
CALL AtualizaAnoEsposa('4', 1973);
CALL AtualizaAnoEsposa('5', 1976);
CALL AtualizaAnoEsposa('6', 1979);
CALL AtualizaAnoEsposa('7', 1983);
CALL AtualizaAnoEsposa('8', 1986);
CALL AtualizaAnoEsposa('9', 1989);

-- 9) Filhos (Pare=1): 1..9 -> 1994,1994,1994,1996,1996,1996,1998,1998,1998
CALL AtualizaAnoFilho('1', 1994);
CALL AtualizaAnoFilho('2', 1994);
CALL AtualizaAnoFilho('3', 1994);
CALL AtualizaAnoFilho('4', 1996);
CALL AtualizaAnoFilho('5', 1996);
CALL AtualizaAnoFilho('6', 1996);
CALL AtualizaAnoFilho('7', 1998);
CALL AtualizaAnoFilho('8', 1998);
CALL AtualizaAnoFilho('9', 1998);

-- 10) Filhas (Pare=2): 1..9 -> 2010,2010,2010,2013,2013,2013,2016,2016,2016
CALL AtualizaAnoFilha('1', 2010);
CALL AtualizaAnoFilha('2', 2010);
CALL AtualizaAnoFilha('3', 2010);
CALL AtualizaAnoFilha('4', 2013);
CALL AtualizaAnoFilha('5', 2013);
CALL AtualizaAnoFilha('6', 2013);
CALL AtualizaAnoFilha('7', 2016);
CALL AtualizaAnoFilha('8', 2016);
CALL AtualizaAnoFilha('9', 2016);