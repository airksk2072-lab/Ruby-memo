puts "1:新規ファイル作成" "2:既存ファイル編集"
play = gets.chomp

if play == "1"
    puts "拡張子を除いたファイル名を入力してください"
    name = gets.chomp
    if File.exist?("#{name}.csv") == true
        puts "同じ名前のファイルが存在します"

    else
        file = File.open("#{name}.csv", "w")
        puts "メモしたい内容を記入してください"
        puts "完了したらCtrl + Dを押します"
        memo = readlines(chomp: true)
        file.puts(memo)
        file.close
        puts "ファイルを作成しました"
    end

elsif play == "2"
    puts "拡張子を除いたファイル名を入力してください"
    name = gets.chomp
    if File.exist?("#{name}.csv") == true
        file = File.open("#{name}.csv", "a")
        puts "メモしたい内容を記入してください"
        puts "完了したらCtrl + Dを押します"
        memo = readlines(chomp: true)
        file.puts(memo)
        file.close
        puts "ファイルを編集しました"
    else
        puts "ファイルが存在しません"
    end

else
    puts "1か2を入力してください"
end