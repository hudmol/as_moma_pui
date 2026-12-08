require 'db/migrations/utils'

Sequel.migration do

  up do
    now = Time.now

    self[:public_content]
      .filter(:key => 'home_page_left')
      .update(:content => "<h3>What's the best way to get started?</h3>
<ol>
<li>Start searching here by keyword or browse the collections on the right</li>
<li>Review our guide on how to use the archives</li>
<li>Consult our guide on researching the museum</li>
<li>Visit our webpage for more information</li>
</ol>
<h3>About the Archives</h3>
<p>The Archives documents the key activities of the museum, our directors, curators,
and all other departments involved in programs and operations since our founding
in 1876. Our collections also include the personal papers and manuscript
collections of people related to the museum, which helps us tell the story of the
institution and its collections.</p>
<p>The Archives holds a variety of materials, including institutional and directors'
records, personal papers, and ephemera that chronicle the history of our
institution.</p>
<h3>Using This Site</h3>
<p>You can browse our finding aids by navigating to the Collections tab (above) or by
scrolling through the list on the right of the page.</p>",
              :publish => true,
              :width => 6,
              :user_mtime => now,
              :system_mtime => now)

    self[:public_content]
      .filter(:key => 'home_page_right')
      .update(:content => '',
              :publish => false)
  end
end
