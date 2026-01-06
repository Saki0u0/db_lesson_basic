-- Q1
  CREATE TABLE departments (
    ->   department_id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    ->   name VARCHAR(20) NOT NULL,
    ->   created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ->   updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    ->   PRIMARY KEY (department_id)
    -> );

-- Q2
  ALTER TABLE people
    -> ADD COLUMN department_id INT UNSIGNED AFTER email;

-- Q3
  INSERT INTO departments (name)
    -> VALUES
    -> ('営業'),
    -> ('開発'),
    -> ('経理'),
    -> ('人事'),
    -> ('情報システム');

  INSERT INTO people (name, email, age, gender, department_id)
    -> VALUES
    -> ('田中太郎','tanaka@example.com',28,1,1),
    -> ('佐藤花子','sato@example.com',31,2,1),
    -> ('鈴木一郎','suzuki@example.com',25,1,1),
    -> ('高橋直樹','takahashi@example.com',35,1,2),
    -> ('伊藤美咲','ito@example.com',29,2,2),
    -> ('中村健太','nakamura@example.com',33,1,2),
    -> ('小林真由','kobayashi@example.com',27,2,2),
    -> ('渡辺清','watanabe@example.com',42,1,3),
    -> ('山本ゆかり','yamamoto@example.com',38,2,4),
    -> ('松本翔','matsumoto@example.com',30,1,5);

  INSERT INTO reports (person_id, content)
    -> VALUES
    -> (1,'本日の営業報告：新規顧客2件を獲得しました。'),
    -> (2,'顧客フォローアップ完了。次回提案資料を準備中。'),
    -> (3,'展示会でのリード顧客10件を整理しました。'),
    -> (4, 'APIのバグ修正と単体テストを完了しました。'),
    -> (5, '新規機能のUIデザインをレビューして改善提案。'),
    -> (6, 'コードレビュー対応およびDB最適化を実施。'),
    -> (7, 'フロントエンドのリファクタリングを完了。'),
    -> (8, '月次決算資料の作成を完了しました。'),
    -> (9, '面接3件を実施し、採用候補を決定しました。'),
    -> (10, 'ネットワーク障害調査を実施し、原因を報告。');

-- Q4
 UPDATE people
    -> SET department_id = FLOOR(1 + (RAND() * 5))
    -> WHERE department_id IS NULL;

-- Q5
  SELECT name, age
   -> FROM people
   -> WHERE gender = 1
   -> ORDER BY age DESC;

-- Q6
  -- peopleのテーブルから'name','email','age'の」カラムを取り出しdepartment_idが１（営業）のレコードだけに絞り込み、登録日時が古い順に並べ替えて取得する。

-- Q7
  SELECT name
    -> FROM people
    -> WHERE (gender = 2 AND age BETWEEN 20 AND 29)
    -> OR (gender = 1 AND age BETWEEN 40 AND 49);

-- Q8
SELECT p.name, p.age
  -> FROM people p
  -> JOIN departments d ON d.department_id = p.department_id
  -> WHERE d.name = '営業'
  -> ORDER BY p.age ASC;

-- Q9
SELECT AVG(p.age) AS average_age
  -> FROM people p
  -> JOIN departments d ON d.department_id = p.department_id
  -> WHERE d.name = '開発' AND p.gender = 2;

-- Q10
SELECT p.name, d.name AS department_name, r.content
    -> FROM people p
    -> JOIN departments d ON d.department_id = p.department_id
    -> JOIN reports r ON r.person_id = p.person_id
    -> ORDER BY p.person_id, r.report_id;

-- Q11
SELECT p.name
  -> FROM people p
  -> LEFT JOIN reports r ON r.person_id = p.person_id
  -> WHERE r.report_id IS NULL;