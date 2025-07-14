-- 題目主表
CREATE TABLE question (
  id SERIAL PRIMARY KEY,
  text VARCHAR(255) NOT NULL
);

-- 選項表
CREATE TABLE option (
  id SERIAL PRIMARY KEY,
  question_id INT NOT NULL REFERENCES questions(id) ON DELETE CASCADE,
  label CHAR(1) NOT NULL,      -- A / B / C / D
  text VARCHAR(255) NOT NULL,
  is_correct BOOLEAN NOT NULL DEFAULT FALSE
);

-- ====== 範例 5 題 ======
INSERT INTO question (text) VALUES
  ('Java 8 中 HashMap 預設初始容量為多少？'),
  ('下列哪一個屬於 java.util.function 套件中的函式介面？'),
  ('哪個關鍵字可用來防止方法被覆寫（override）？'),
  ('哪個 Collection 保證維持插入順序？'),
  ('Java 17 標準版本正式支援哪項 switch 改良？');

-- Q1
INSERT INTO option (question_id,label,text,is_correct) VALUES
  (1,'A','8',FALSE),
  (1,'B','16',TRUE),
  (1,'C','32',FALSE),
  (1,'D','64',FALSE);
-- Q2
INSERT INTO option (question_id,label,text,is_correct) VALUES
  (2,'A','Consumer',TRUE),
  (2,'B','Serializable',FALSE),
  (2,'C','Runnable',FALSE),
  (2,'D','Comparator',FALSE);
-- Q3
INSERT INTO option (question_id,label,text,is_correct) VALUES
  (3,'A','final',TRUE),
  (3,'B','static',FALSE),
  (3,'C','abstract',FALSE),
  (3,'D','private',FALSE);
-- Q4
INSERT INTO option (question_id,label,text,is_correct) VALUES
  (4,'A','LinkedHashSet',TRUE),
  (4,'B','HashSet',FALSE),
  (4,'C','TreeSet',FALSE),
  (4,'D','ConcurrentHashMap',FALSE);
-- Q5
INSERT INTO option (question_id,label,text,is_correct) VALUES
  (5,'A','Switch Expression',TRUE),
  (5,'B','Pattern Matching for instanceof',FALSE),
  (5,'C','Record 類別',FALSE),
  (5,'D','Sealed Classes',FALSE);