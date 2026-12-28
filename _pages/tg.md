---
layout: default
title: Телеграм
permalink: /tg/
---

<div class="post detailed tg">
  <h1>Телеграм</h1>
  <p class="author_title">{{ site.author }}  ·  <a href="https://t.me/blog_27325">t.me/blog_27325</a></p>

  <center>
    <div class="lang-picker">
      <button data-lang="ru" class="active">🇷🇺</button>
      <button data-lang="en">🇺🇸</button>
      <button data-lang="fr">🇫🇷</button>
    </div>
    <p><a href="#" class="read-more" id="tg-random">Случайный пост</a></p>
  </center>

  <div class="posts">
  {% for p in site.data.telegram %}
    <article class="post tg-post" id="tg-{{ p.id }}">
      <p class="author_title"><a href="#tg-{{ p.id }}">{{ p.time | date: "%B %e, %Y" }}</a></p>
      {% if p.reply_to %}<p class="post_date"><a href="#tg-{{ p.reply_to }}">↪</a></p>{% endif %}

      {% if p.photos.size > 0 %}
        {% assign imgs = p.photos | join: "," %}
        {% assign cid = "tg-carousel-" | append: p.id %}
        {% include carousel.html id=cid images=imgs %}
      {% endif %}

      <div class="entry">
        <div class="content-ru active"><p>{{ p.text }}</p></div>
        <div class="content-en"><p>{{ p.en | default: p.text }}</p></div>
        <div class="content-fr"><p>{{ p.fr | default: p.text }}</p></div>
      </div>

      <a href="https://t.me/blog_27325/{{ p.id }}" class="read-more">Telegram</a>
    </article>
  {% endfor %}
  </div>
</div>

<script>
document.getElementById('tg-random').onclick = e => {
  e.preventDefault();
  const posts = document.querySelectorAll('.tg-post');
  location.hash = posts[Math.floor(Math.random() * posts.length)].id;
};
</script>
