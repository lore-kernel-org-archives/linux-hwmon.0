Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893141;
	b=k6L1LZIQXtHaXfW6UwEYutR0AAF8PM0A8IWwZ5gQdXI/J7N6ZMgXaPpNOjqCRZD6yObi
	 ohjG/w0Tuc/WsAo5fX3XUEZ7CCSEBIUInyi1r+I21wEo01zZfjujq0gUH7uC9urY+BFhy
	 A0yVVZWvJHr9DVPTh1My/u2+oP7zt/hJNn/SANKMVZpWOSsz2m9yr/pbpOvgBBU58kLpc
	 jjsDmW/jcE1o5eFWhEraxEqI9Oww4INtWaZzOj1O9d2jORCD3lhWZivWlTaPz/n2hWcah
	 w3ay8I+n7X58GYVqA0H1thuddtwdbaATPrypVaUGygrGivkDDPwuZOt1QwrUyQuTbKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893141;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pG13lSzgxvDQEmKdZdT2PUQS7IjRnLbFpWfiNv0Ri+k=;
	b=RmkdaG/Z+5dUpIdQ2WfV4OANRdWh1ndZ/sPBiGkDatCJqrEUItz3XdQrURi1VqJs+9ej
	 3YDflG88xbEn+Ms6yZggHQIFvuAbJKhzrfUzHehaF3G4mwHEO1BMH4loBKyG4IQG8DvH+
	 7nSm/k9OqV1jC89xgo586TtxE/tilGq0A8PKT5brnOChaTKAMZ38VOdM3pkLuyMPr8eSR
	 bgWGJeH+oqs8D5/KpDM66IclgtDW21WGtJt98bYhJYokwacth564FWBRf9cy5b3TN018T
	 0k6ALk2Rb5lNLRo6G5fCsLxJ17J/Bz7Iv0tSpAMmSlm3Z6PQjALKM93AAbbL376gDTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sm7Eot5r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F9E9606A323;
	Thu, 10 Dec 2026 08:59:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sm7Eot5r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EB8B1F00A06;
	Thu, 10 Dec 2026 08:59:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796893141;
	bh=pG13lSzgxvDQEmKdZdT2PUQS7IjRnLbFpWfiNv0Ri+k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Sm7Eot5r9PuWNnXInp+5vOtHHBvvNX4G++PDRgV6S9aRSL5DKEwRQTfCymfYtYfI4
	 Pmk473olPjUM3SJ7Q1eXvJYK/YgkBK3o2n2jU8Xb+jHhl6N8/JRGVBYOncxJhSmy98
	 MJkwrqo2OE5TwvlZW8210pGJYhGWPsjFENO0k5vQYEAT4lmK+vmJYDoe2cpRzsynRK
	 K6+Z/aUNbRD+BXfaV0LfZ0cBynVWNwlaIU5hxixC5sHTK1REI8mQRoxb4tQ9CLx+6R
	 QrgTznpdgKigKDo88yyHtSnk4MsM/YrmEzzP555n0i90zBKd88g/NrW5I92i5gOLoz
	 XcypSvSPh1Qig==
Date: Thu, 10 Dec 2026 09:58:57 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: wenswang@yeah.net
Cc: linux@roeck-us.net, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, vjardin@free.fr, carl.lee@amd.com, ythsu0511@gmail.com, 
	linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 1/2] dt-bindings: hwmon: Add MPS mpq8746
Message-ID: <20261210-bulky-crafty-coucal-ff1ac3@quoll>
References: <20261209033521.1481417-1-wenswang@yeah.net>
 <20261209033636.1481658-1-wenswang@yeah.net>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261209033636.1481658-1-wenswang@yeah.net>

On Wed, Dec 09, 2026 at 11:36:35AM +0800, wenswang@yeah.net wrote:
> From: Wensheng Wang <wenswang@yeah.net>
> 
> Add support for MPS mpq8746 controller.
> 
> Signed-off-by: Wensheng Wang <wenswang@yeah.net>
> ---
>  Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml b/Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml
> index d7a32fb3b7af..1cb6465b2025 100644
> --- a/Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml
> +++ b/Documentation/devicetree/bindings/hwmon/pmbus/mps,mpq8785.yaml
> @@ -20,6 +20,7 @@ properties:
>        - mps,mpm82504
>        - mps,mpq8646
>        - mps,mpq8785
> +      - mps,mpq8746

Why random order?

Best regards,
Krzysztof

