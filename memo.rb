require "csv"

loop do 
  puts "1 → 新規でメモを作成する / 2 → 既存のメモを編集する"
  memo_type = gets.to_i

  if memo_type == 1
    puts "新規でメモを作成します。拡張子を除いたファイル名を入力してください。"
    file_name = gets.chomp
    
    puts "メモの内容を入力してください。Ctrl+Dで保存します。"
    input_memo = readlines
    
    CSV.open("#{file_name}.csv", "w") do |csv|
      csv << input_memo
    end
    puts "保存が完了しました。"
    break 

 elsif memo_type == 2
    puts "編集したいファイル名を（拡張子を除いて）入力してください。"
    file_name = gets.chomp
    full_path = "#{file_name}.csv"

    if File.exist?(full_path)
      puts "既存の内容を消去して新しく書き直します。内容を入力してください。最後にCtrl+Dで保存します。"
      input_memo = readlines
      
      CSV.open(full_path, "w") do |csv|
        csv << input_memo
      end
      puts "編集（上書き）が完了しました。"
      break 
    else
      puts "指定したファイル（#{full_path}）は存在しません。メニューに戻ります。"
      puts "--------------------------------------------------"
    end

  else
    puts "不正な値です。1か2を入力してください。"
  end
end