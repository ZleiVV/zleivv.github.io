# frozen_string_literal: true

# Generates dedicated scoped subcategory pages at /categories/<parent>/<sub_category>/
# so shared platform subcategories (e.g. Root-Me, Hack The Box, TryHackMe) display
# only the posts belonging to both the parent category and that subcategory.

module Jekyll
  class ScopedSubcategoryPage < PageWithoutAFile
    def initialize(site, parent_name, sub_name, posts)
      parent_slug = Jekyll::Utils.slugify(parent_name.to_s)
      sub_slug = Jekyll::Utils.slugify(sub_name.to_s)
      dir = File.join("categories", parent_slug, sub_slug)

      super(site, site.source, dir, "index.html")

      self.data = {
        "layout" => "category",
        "title" => "#{parent_name} — #{sub_name}",
        "parent_category" => parent_name,
        "parent_slug" => parent_slug,
        "sub_category" => sub_name,
        "posts" => posts
      }
      self.content = ""
    end
  end

  class ScopedSubcategoryGenerator < Generator
    safe true
    priority :low

    def generate(site)
      grouped = Hash.new { |h, k| h[k] = [] }

      site.posts.docs.each do |post|
        cats = post.data["categories"]
        next unless cats.is_a?(Array) && cats.length >= 2

        parent_name = cats[0].to_s
        sub_name = cats[1].to_s
        next if parent_name.empty? || sub_name.empty?

        grouped[[parent_name, sub_name]] << post
      end

      grouped.each do |(parent_name, sub_name), posts|
        sorted_posts = posts.sort_by { |p| -p.date.to_i }
        site.pages << ScopedSubcategoryPage.new(site, parent_name, sub_name, sorted_posts)
      end
    end
  end
end
