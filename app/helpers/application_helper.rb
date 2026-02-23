# Methods added to this helper will be available to all templates in the application.
module ApplicationHelper

  def breadcrumb(*items)
    items.join ' : '
  end

  def time_short(datetime)
    datetime.strftime("%I:%M %p").gsub(/^0/,'').downcase if datetime
  end

  def datetime_short(datetime)
    datetime.strftime("%Y-%m-%d %H:%M") if datetime
  end

  def datetime_long(datetime)
    "#{date_long(datetime)} #{time_short(datetime)}" if datetime
  end

  def date_long(date)
    date.strftime("%a %b %d %Y") if date
  end

  def date_short(date)
    date.strftime("%d-%b-%y") if date
  end

  # Override ActionView::Helpers::DateHelper#time_ago_in_words to handle timezone conversions
  def time_ago_in_words(from_time, include_seconds=false)
    distance_of_time_in_words(from_time, Time.zone.now, include_seconds)
  end

  def tab_item(label, path)
    "<li class='#{request.path == path ? 'selected' : ''}'><a href='#{path}'>#{label}</a></li>"
  end

  def today_visits_path(params={})
    today = Time.zone.today
    day_visits_path params.merge(:year => today.year, :month => today.month, :day => today.day)
  end


  # View helpers migrated from Markaby
  #TODO: figure out a cleaner way to do this with HAML
  def labeled_input(label_value, attributes={}, &block)
    required = attributes.delete(:required)

    content_tag(:li) do
      label_content = content_tag(:label, class: 'desc', **attributes) do
        label_html = label_value.html_safe
        label_html += content_tag(:span, '*', class: 'req') if required
        label_html
      end

      block_content = block_given? ? capture(&block) : ''
      (label_content + block_content).html_safe
    end
  end

  def labeled_value(label_value, value)
    content_tag(:li) do
      label_div = content_tag(:div, label_value, class: 'label')
      value_div = content_tag(:div, value, class: 'value')
      (label_div + value_div).html_safe
    end
  end

end
