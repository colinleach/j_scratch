# Instructions

You work for a company that is developing a chatbot.
It is still very simple, so your task is to help it to understand what people write.

Please use regular expressions in every task, even where there is another way.

## 1. Recognize a command

If someone wants something from the chatbot, the message has to *begin* with the word `Chatbot`.
Uppercase and lowercase letters make no difference.
It has to be a whole word, so `Chatbots` is not enough.

Define the monad `is_command`.
Its argument `y` is a message, a string.
It returns `1` if the message is a command, and `0` otherwise.

```j
   is_command 'CHATBOT, play a song!'
1
   is_command 'Hey Chatbot, where is the closest pharmacy?'
0
```

## 2. Remove the emojis

The chatbot does not understand emojis.
It gets each of them as the word `emoji`, followed by a number of one or more digits.

Define the monad `remove_emojis`.
Its argument `y` is a message, a string.
It returns the message without any emojis.
Everything else stays as it is, including the spaces.

```j
   remove_emojis 'I love games emoji3465 a lot'
I love games  a lot
```

## 3. Tidy up the spaces

Removing the emojis leaves too many spaces.

Define the monad `tidy_spaces`.
Its argument `y` is a message, a string.
It returns the message with a single space wherever there were several spaces next to each other.

```j
   tidy_spaces 'I love games  a lot'
I love games a lot
```

## 4. Check a phone number

The chatbot can use a phone number only if it has the form `(+##) ###-###-###`, where each `#` is a digit.
There must be nothing before or after it.

Define the monad `is_phone_number`.
Its argument `y` is a string.
It returns `1` if the string has this form, and `0` otherwise.

```j
   is_phone_number '(+34) 659-771-594'
1
   is_phone_number '659-771-594'
0
```

## 5. Find the websites

The chatbot likes to hear about interesting websites.

The address of a website has two or more parts with a dot between them, such as `exercism.org` or `code.jsoftware.com`.
Each part has one or more letters or digits.

Define the monad `find_websites`.
Its argument `y` is a message, a string.
It returns a list of boxes with all the addresses in the message, in the same order.
If there are none, the list is empty.

```j
   find_websites 'Look at exercism.org and code.jsoftware.com today'
┌────────────┬──────────────────┐
│exercism.org│code.jsoftware.com│
└────────────┴──────────────────┘
```

## 6. Greet the user

The chatbot knows the names of its users in the form `Smith, John`, with the last name first.
Both names have only letters from A to Z.

Define the monad `greet`.
Its argument `y` is a name in this form, a string.
It returns a greeting with the first name before the last name.

```j
   greet 'Smith, John'
Nice to meet you, John Smith
```
