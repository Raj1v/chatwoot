class Microsoft::CallbacksController < OauthCallbackController
  include MicrosoftConcern

  def show
    @response = oauth_client.auth_code.get_token(
      oauth_code,
      redirect_uri: "#{base_url}/#{provider_name}/callback",
      scope: [
        'offline_access',
        'https://outlook.office.com/IMAP.AccessAsUser.All',
        'openid',
        'profile',
        'email'
      ].join(' ')
    )

    handle_response
  rescue StandardError => e
    ChatwootExceptionTracker.new(e).capture_exception
    redirect_to '/'
  end

  private

  def oauth_client
    microsoft_client
  end

  def provider_name
    'microsoft'
  end

  def imap_address
    'outlook.office365.com'
  end
end
