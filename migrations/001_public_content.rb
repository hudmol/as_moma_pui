require 'db/migrations/utils'

Sequel.migration do

  up do
    create_table(:public_content) do
      primary_key :id
      String :key, :null => false
      TextBlobField :content, :null => true
      Integer :publish, :default => 0
      Integer :width, :default => 6
      Integer :lock_version, :default => 0, :null => false
      apply_mtime_columns
    end

    now = Time.now

    self[:public_content].insert(
                                 :key => 'home_page_left',
                                 :content => 'placeholder content for home page left',
                                 :create_time => now,
                                 :user_mtime => now,
                                 :system_mtime => now,
                                 )
    self[:public_content].insert(
                                 :key => 'home_page_right',
                                 :content => 'placeholder content for home page right',
                                 :create_time => now,
                                 :user_mtime => now,
                                 :system_mtime => now,
                                 )
  end

  down do
    drop_table(:public_content)
  end
end
