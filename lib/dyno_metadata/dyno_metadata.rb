# frozen_string_literal: true

module DynoMetadata
  module_function

  def app_id(default: "9daa2797-e49b-4624-932f-ec3f9688e3da")
    fetch "HEROKU_APP_ID", default
  end

  def app_name(default: "example-app")
    fetch "HEROKU_APP_NAME", "FLY_APP_NAME", default
  end

  def dyno(default: "web.1")
    fetch "DYNO", default
  end

  def dyno_id(default: "1vac4117-c29f-4312-521e-ba4d8638c1ac")
    fetch "HEROKU_DYNO_ID", "FLY_ALLOC_ID", default
  end

  def fly_alloc_id(default: "b996131a-5bae-215b-d0f1-2d75d1a8812b")
    fetch "FLY_ALLOC_ID", default
  end

  def fly_region(default: "ams")
    fetch "FLY_REGION", default
  end

  def fly_public_ip(default: "127.0.0.1")
    fetch "FLY_PUBLIC_IP", default
  end

  def fly_vcpu_count(default: "99")
    fetch "FLY_VCPU_COUNT", default
  end

  def fly_vm_memory_mb(default: "1337")
    fetch "FLY_VM_MEMORY_MB", default
  end

  def release_created_at(default: "2015-04-02T18:00:42Z")
    fetch "HEROKU_RELEASE_CREATED_AT", "RELEASE_CREATED_AT", default
  end

  def release_version(default: "v42")
    fetch "HEROKU_RELEASE_VERSION", "RELEASE_VERSION", default
  end

  def slug_commit(default: "2c3a0b24069af49b3de35b8e8c26765c1dba9ff0")
    fetch "HEROKU_SLUG_COMMIT", "RELEASE_COMMIT", default
  end
  singleton_class.send(:alias_method, :commit, :slug_commit)
  singleton_class.send(:alias_method, :release_commit, :slug_commit)

  def slug_description(default: "Deploy 2c3a0b2")
    fetch "HEROKU_SLUG_DESCRIPTION", default
  end

  def short_commit(length = 7)
    slug_commit[0, length]
  end

  def to_h # rubocop:disable Metrics/MethodLength
    {
      app_id:             app_id,
      app_name:           app_name,
      dyno:               dyno,
      dyno_id:            dyno_id,
      release_created_at: release_created_at,
      release_version:    release_version,
      slug_commit:        slug_commit,
      slug_description:   slug_description,
      short_commit:       short_commit,
    }
  end

  private_class_method def fetch(*variable_names, fallback)
    variable_names.each do |var_name|
      return ENV[var_name] if ENV.key?(var_name)
    end

    fallback
  end
end
