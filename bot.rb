require 'telegram/bot'
require 'dotenv/load'   # читаємо .env

token = ENV['TELEGRAM_BOT_TOKEN']

unless token && !token.empty?
  abort "Встанови TELEGRAM_BOT_TOKEN у файлі .env"
end

WELCOME_TEXT = "Привіт! Я echo-бот. Надішли мені будь-яке повідомлення — я його повторю."

Telegram::Bot::Client.run(token) do |bot|
  puts "Bot started..."
  bot.listen do |message|
    next unless message && message.chat

    case message.text
    when '/start'
      bot.api.send_message(chat_id: message.chat.id, text: WELCOME_TEXT)
    when String
      # echo: повторюємо те, що надіслав користувач
      bot.api.send_message(chat_id: message.chat.id, text: message.text)
    else
      bot.api.send_message(chat_id: message.chat.id, text: "Я поки що працюю лише з текстом.")
    end
  end
end
