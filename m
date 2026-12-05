Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796451150;
	b=Z7HzwFQbbqhwS8LHQVXQSCB3GYBMJ5o49O7ItA6mVJUwekJTXcKkEESAP5mqj8OVS/EI
	 HDxXVde6LEFFf6ceMyshEEX4ZEmDAY6Wb2nt3dcDxKAkzrIO3i//PgYgAGa/xp96tOhT6
	 iuucgQaDYtZlNfH8FcrMSU0evStIRqCm1Onc1CnS4P8xLRuxV237gCWeaV2HV6oymuGD/
	 H6qDosvf6XNYrIButpKOvOFDC7c+O3gjxYz8biGJdEMLbtlPqQp28TjYG26O9wPuFBzOH
	 5pdJfangSzoYbaFXXvbhta1VOC7Yj8fjCA4ZrWcVT+hU5dGGZMNSN1xIUVPzlhN23Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796451150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=5pXhZSzTGqvuzbkhr+CcV25WGAgRf40MIv0bEumP6ZQ=;
	b=QFbjnf9Q4AQfg/IpAQLvqObVzXNQE5d8N7/kjCXkUh1JCDaxSoc+NnoWvn1VcrH9M1L0
	 2fPTkd5akTsAgxq+RmO1b9UpUpfTEBWxfCROfCRpoD5DDHsIuOHRUamIUu7vYX9B9xch7
	 8h/yKZjUDnAyJ1TpUgsGwUQhtrlAG+OJgYPfv0l6Xv5ZeboDm2trZUwj8B7aeVzy0PcfC
	 gewMFNzSkzps7kovgZeNYLw0v5H2s7PYmDFE7Onl+kCPQYYtB+c1eJ7HEB4MZdCz1sq2b
	 CWj2uQLdc7GW4ilESEGS3nL58xk8JYfIpc84MrIs2XPfhbBcxWfrcJunrR9Fr5GsJxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CTfoO6I7;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C47606A32F
	for <linux-hwmon@vger.kernel.org>; Sat,  5 Dec 2026 06:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47C47606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CTfoO6I7
Received: by mail-pj2-f5.google.com with SMTP id 98e67ed59e1d1-3b41c8d9767so755005a91.1
        for <linux-hwmon@vger.kernel.org>; Fri, 04 Dec 2026 22:12:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796451149; x=1797055949; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5pXhZSzTGqvuzbkhr+CcV25WGAgRf40MIv0bEumP6ZQ=;
        b=CTfoO6I7ilgIO/y+ynRtTcM7d6NxUKUgB9FHZaolNFW7JvQLCO/3eFbY6mxG4So8TY
         I6/wgKAeV6n4Zl/eur2tox3bpAhxZHL+evFDL2wYUtEqehiTKzSXndS9tyVQ+dT89Kfk
         9LwP5gAHqLTMSUXBjcJng9v/KMhZpwhgjzU7p/FHJkC3dgUeqUY0TDAIsn5rohX40Ib8
         /LkAsWqztwqJVtBDtfDt9hAdxYAHJoVQ6teoj4J+3A6zKXhQzfb+DtCghrLofd1b543I
         yQcBvSnyZ/v/moOhuzcHruGNfbE75MEDzI8yLsLlVHIAnvIrkn33HbtMAj++jBnhYlZ7
         5FWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796451149; x=1797055949;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5pXhZSzTGqvuzbkhr+CcV25WGAgRf40MIv0bEumP6ZQ=;
        b=x3duotGE3UmIxbvqVhbKsr9jQqrDblYbEB2uC2jzSViySfpyroOMZVErA/uza3EzYW
         EW4feuwAnHgIiqsHwfDU7FPWZmgbhDMB7iKvzJoPb9ZOUpmsaKnMvQiilEovcpl6Ejmh
         VIr8QsDmamibFF60axdsPZ8zN7bzVd/uYYU8bwkYW++Yqy+g+SEuW4On40SnUK37+DlM
         skZpMQ6Ik4gghLtxgJiVQFhz+FyDEOAD7HMQ+/5lVW9Rp8ggW8N9vl0GKHfM6ACV64wr
         OPYhwlYbFb3KorhQB9/XHe8Zc0E9qPzWlP7Y7hRfW+1fWe/QJkkr53EzUJoj0Mn4rHop
         dO3w==
X-Forwarded-Encrypted: i=1; AL+hErEwYepBYGhOYfx49uF8yNHHMPvKpoDw0uT3MICDLqj2r9ZMjQtU2nfLbbXgA6zg4OX5b2NmtHNEtrNtHw==@vger.kernel.org
X-Gm-Message-State: AB4q+uG2zkcx0S0fliDWHsgTOURoIi7fEEuESSwLsx1eG0J4U0+CH1ia
	+KdNU/dwZIfczDbXymg6GcTG1JnkJgKs8LmbtCVCvU8Ubuw1aMSkaap5
X-Gm-Gg: AZFdTZflyxS4i7QxHZclQ0Je/dC6mZw8JZS8rWr2SanYQlQvSf02iS8C4rYyc+3/0+Y
	NpThjiGpFs3EqyKmN4Nhq6TpI/AEY5XVgbq15hHiKX++lQPMUB4rRI3/A2wKOhwmyf55Q+Zbj/b
	LZi9NLgatGT67vcTDmGD10qVhbhpTjblqzsWKX7qk5UkAd6NSo0Dybfg/vi+OqNx1XetVQu06xN
	FZtAV96ToOJ4nAnTCoE+P7pmujhQBJsZA1E6R/i9YIyQhvN80qYaGfChAHcO08Z1klXYr1iPpd6
	CILDGz2nHHfXGxQjnxer3R1kN7LBETeP7oJsZ8fKoXFv8ZKWcKnSZkFkvd0QysrD5zGSraMiSK2
	3NQ++ytl8zunB5PCEx2HTt5dnZrhbWUufqLtc9nw0NzibQSII6Cu6/ni+XmFu6KCjhOpcmuzCMo
	USixcLYERS4QjEugZCJvhBFsqzg8iNqhsZJoSmCJnljeACVvF/UaRLS2bhUUOh3iXX8UKxxRz3u
	zA8rgnw2idn3ccnxZRhoHff08TRhz3rN+YjrP6dtMsWCU8fsXpthl6bMKza5wc6BygUPTroBbDV
	Oso519aR56E1c7vWQ8jO9e7COojd5fIgzaGxYrOZqT1okJWb5l4ZRuYtrFWJ9P62KkZPUuPxT9r
	CYOh617mf/i7fxNLM0Ds2pl6gaogEm4ZA+DreUGw3kmA6JClbPLdwVSjPxFc7r0Q=
X-Received: by 2002:a17:90b:3c87:b0:3b4:1877:8d31 with SMTP id 98e67ed59e1d1-3b5e06a52d3mr3683996a91.55.1796451149511;
        Fri, 04 Dec 2026 22:12:29 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10dadsm12777293a91.5.2026.12.04.22.12.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:12:29 -0800 (PST)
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
Subject: Re: [PATCH] hwmon: (coretemp) Fix missing sensors with uneven core
 counts
From: Aveline Noir <jm5905938@gmail.com>
Date: Sat, 05 Dec 2026 17:11:58 +1100
Message-Id: <179645111811.67880.3345962964296795906.b4-reply@b4>
To: Guenter Roeck <linux@roeck-us.net>
Cc: =?utf-8?q?Asaf_Nuri_Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>, 
 bakshansky.lists@gmail.com, linux-hwmon@vger.kernel.org, 
 sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev
In-Reply-To: <94a95c13-f8f2-499c-9ebf-ea78b1d128e4@roeck-us.net>
References: <20261205-coretemp-core-limit-v1-1-a7020e0e4208@gmail.com>
 <sashiko-outbox-250056@kernel.org>
 <179639723863.189176.13371373187896915542.b4-reply@b4>
 <94a95c13-f8f2-499c-9ebf-ea78b1d128e4@roeck-us.net>
X-Mailer: b4 0.16.0

Hi Guenter,

On Fri, 04 Dec 2026 12:34:41 -0800 Guenter Roeck wrote:

> Please do not use the "old code was bad, this isn't worse"
> pseudo-argument.

Ah, got it. I'll avoid that.

> > Guenter, I can switch to kvzalloc_objs() in v2 if you prefer.
>
> Please do. Ultimately, the driver should switch to dynamic allocation,
> but that should be a separate effort.

Will do in v2. I can look into the dynamic allocation separately
afterwards.

Thanks,
Aveline Noir
