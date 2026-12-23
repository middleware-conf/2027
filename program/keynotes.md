---
title: Keynotes
---

{% if site.keynotes.size == 0 %}
Keynote speakers will be announced here later.
{% else %}
<ul>
  {%- for k in site.keynotes %}
  <li><a href="{{ k.url | relative_url }}">{{ k.title }}</a> — {{ k.speaker }}</li>
  {%- endfor %}
</ul>
{% endif %}
