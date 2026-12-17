Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490398;
	b=HERQNBMR0W4XX+Nmrk151YRq/BvXZMzvkru5drTfveojz7WoQJXXMmJiRZUP6gcoXebq
	 c55YEpdCrb8T9XYMCBxSfIKVAkKqiu6vZjge7K3F+QPpKHeHaIXFokN8H5BW0V1XB8Z/X
	 2mSfRnsBk/8SW4hSxooz5StJbtl/cvXFrtC3U/JYlWy42voY4jY8YFn+vJhM2Xj5uQe9G
	 TBixCRFji2usUEsA9RQrBIXv1xSyGYaSXJZzZQSawcI4SHJPk8G7F5oaXZAXwj+Ge3cGp
	 VTwRbk2lYQYo7jif47aplLvgNLK7urtF0QfIyljDOVxtdO/YXvR7BnAN4Qh47GPuiKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490398;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=v0xli0bbBJahZPLYtYTISyNR3fXIbA7AhbkbnuFGVSA=;
	b=U8RwniP0RfOyePvbzQ2lWa9Fd63o+usXE2nNve3JKh0rZuH60HsiaVshMAqcPU3KXKAG
	 tFFoH/+GqnncghMMwEPPpFlLfAP4a2orJSvmzr5MuDXPjMOJw8w0dtz4gZNGOPzTD3M4P
	 jaTFsc2+wIE0XCMV5f14rib38TaVJHEF5hemNpA85lfVD+ZxuaP3VB3gIXFCbgNbvCOEE
	 wPghEaamgfx6jN9dWUjg3nMxZCKHDw7QePM5iiY/YVhhT1rYf/48llXqlfSgfxPbP4LLE
	 DrH2vg651c/osYhV4k35iTz4zUDNjlwbrSn8s3iZgYFk2eoV415X8XBBC7GDIpA5Bag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fQwjXk9D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30EFF606A31D;
	Thu, 17 Dec 2026 06:53:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fQwjXk9D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38F1C1F00936;
	Thu, 17 Dec 2026 06:53:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797490398;
	bh=v0xli0bbBJahZPLYtYTISyNR3fXIbA7AhbkbnuFGVSA=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=fQwjXk9DUnSwMix6nCXWHnl5Ia+h8nvWNb4oEgPSQ29Tjrdgt8uN2FLM7XPNQyv2C
	 +lGGhGlOux09XarMyFr1q7rW+hRwMInMV2T+Z7GHJ65Ch+bIiRQpojCP336EyJn6RA
	 8ZlvNoIM7sCXstJLQXu7wJQjYA5BQwV0jKvZR57w6ndUViZnR3mKDuW7V1Jz46nJJw
	 l9zSmndNVhlIdoZxgftax8gPPpiBgfBDaTtr3p7xGZTgptRlQla7hNt1FoB/bUF9bj
	 mpEs2y2O9N2l9IGa4Q7bY2KWSy750yt0dXvr5v+LU5I1uU2dplGdr8Ks5ONHu2HvEv
	 CbJSNnyb+2oIQ==
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 1/3] dt-bindings: hwmon: add DS1621 family to
 trivial-devices
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Miao Tianzhong <3514767322@qq.com>
Cc: Guenter Roeck <linux@roeck-us.net>, linux-hwmon@vger.kernel.org, 
 devicetree@vger.kernel.org, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261216-ds1621-v1-v2-1-1d1a96cfb392@qq.com>
References: <20261216-ds1621-v1-v2-0-1d1a96cfb392@qq.com>
 <20261216-ds1621-v1-v2-1-1d1a96cfb392@qq.com>
Date: Thu, 17 Dec 2026 07:53:14 +0100
Message-Id: <179749039421.16237.7263790854811061602.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-16 16:01 +0800, Miao Tianzhong wrote:
> Add compatible strings for the DS1621, DS1625, DS1721 and DS1731 digital
> thermometers and thermostats to trivial-devices.yaml. DS1631 is already
> listed there.
> 
> Signed-off-by: Miao Tianzhong <3514767322@qq.com>

FYI, I am not going to do the same work twice, but just ignore your
emails.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
