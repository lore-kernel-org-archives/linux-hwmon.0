Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797087838;
	b=3FaLCsoTDTgzHGt+WveRH/E/1XDhJzQWFyXr7kpvu6mI98zIybT/YhisBHOGFNvqKseT
	 Vuu2fGNwU34CM9ha8zf//Em8Xw/B0yagh3DKD6vj0dzMh7HfSHqFfuVUan5ywaxp7vZj0
	 W0VF61kvUAIm0n+vdlQd5ya7q+5/YgM2jWKDA7CdEmCvhsPIepuKLjlOsLOrs9GdOMD7O
	 O6C4JkUpD2WyByd5bzmn4OnEwx/OpVt2qEHLJEbGiT8FnPabgsTBm1MbAWCYffuXztKP3
	 Jwkir28BP99kfYEZx+AfSJpfhVdLhbf1nAs9nKql8wvwA4+P0WVS4LO09pAQ0p0foBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=gDLsMjfWysFhymn+ZDF7ogQ9cLwttKlFLBxDaL18a9U=;
	b=YevA2mtNof8xPda//207rwZtb7y2TF9r0dLlPNYCQQQNbyrYI+xVQBe7QdioBYDY90wn
	 Z8p10o+gwHQjw1QP3KDuuvn799u8POvQg2qbQ4loNqMjiC7k/JwPkpvY2sV0mv5DlvRpQ
	 2heUt99xasgirlVnwb7H3LqiKISNadYH+NJ/Nu9aDH3Cp98J5BApXqbRueQDjlrlt9hvV
	 jmQ4wgxIXumq5sxwNBtXAzTXfjp2llwBcqGQasX7vE0r9hMn1zm+G3dIaOSChNGs1/2SV
	 Gencb0/bseLNg1Xzh98lUEuSpWSX9duyEIdCmDR/Nr6XIA1c+dt8R2Wk8qhV40Vuc/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DmcNosJr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B958606A329
	for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 15:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B958606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DmcNosJr
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b4fb5d96b3so20794457b3.1
        for <linux-hwmon@vger.kernel.org>; Sat, 12 Dec 2026 07:03:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797087837; cv=none;
        d=google.com; s=arc-20260327;
        b=JZC12vU1WHCxtrjy5n3MeLf2/eAZ/2ewEaN8Z1ys6MRzHoYgXrFj54ccq677P7lHHM
         YEYMUiuk314Y1JxynqwkZpyWxotUnnWYOG+w4r/Tj4F+fNcAgX9nZ632x2CbqUN80TkT
         /DeUgxFGmDQBd/0IDN+cvyuiB7xOpWyuOdHGEWzBbJqzAs/n2taj3h9j0BSMhwHft+8D
         /Ty6inZknGnA58TUyvZemXg++zJPToMpgGApjaV1RCqzrGTxD30iykows7lSHfYZ4nRn
         SJow5rgX3v87wX40YD1g55v0MqOhh//vD3OmNrZHSqDTSlO1BWZKD5j0SRuOaduNqaUg
         evFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=gDLsMjfWysFhymn+ZDF7ogQ9cLwttKlFLBxDaL18a9U=;
        fh=rGScBEK75OLze0M1aazyOzW1ARAgndmFWnsYNRuZW2Y=;
        b=c93M4fyJQXVvWydB+UCHr1Pj+yR2i+wuO3v6/WDWoox/LLkvLpYytkXzAdXq3kpEcF
         EVIj1AEOJPVk7Qfxtel38YvvQgFCvEhq+c+dNjWj5kG4M+9XDpCapmmq89lv+yafrXgZ
         YM49lrYsmtxDvmqnk4khTUaCd2+GxcoMp5qsm6xP3aKQPwOpwgKzqAjDW5UvEO1Pw7F+
         HMgnq6GPRO7qRWkrUZIIghGQJ4b9GaGZDKsgIeudpvS/gVGuyN3mwRfk2ZS23NKz8/9P
         CzqZghCgI8gdlcswSIIIFaOW/ZuSxtzcyasY3bkXc3cX47YUgQwpFWCRDvKboRrLcOUe
         P9xw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797087837; x=1797692637; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gDLsMjfWysFhymn+ZDF7ogQ9cLwttKlFLBxDaL18a9U=;
        b=DmcNosJrTx24jwGQr8mvFFM1vQcW3DYIWQCaE6yDavBKb7yWYA7b2ke2dxmowyuM3P
         bhx+9HfkEnajc/3SubnE5/pLtDiCuVJoH+j8R9ZS2b3k/bspjig88T+LJxkwTmFXQdt/
         rky/8v0cnd0EkGJfuhwOhaZXrl4w5d5VJ9VWKCIGujDpirIcepCRG0wbTiv5zHuxPFic
         HKnaDETo4oDArsj6hQQUde4yGocuvpftSwtBWZ4k9j5SZQr1/apJWg7lee2ux8ZV3dy2
         ZWzfN9b148yYCA7SKJweZMCVVDtUuaskj1IPtoW80N7dOLQG4MhuJrg68aVE1n8LImG/
         kfCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797087837; x=1797692637;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gDLsMjfWysFhymn+ZDF7ogQ9cLwttKlFLBxDaL18a9U=;
        b=saRMNcP8PqwLOqPxamrrxeKxqOE+RdpWmsuk3A9rZUXAq/F+KuL8xpXu6YkvhELuIH
         eKUko8iOIFuNyg1AntSynELuRTcDn2sH76ufiJ21t9taZZOD5YshiSeWViVR0AxAtCWe
         NtmX8BCeXGwILu/egbD1Jvtna1NMDmBZeOiZmiHR3QOISjRBJyfEc4m+KKYpswUfpxE+
         rgvzRWttuy+BttU4Fz6t+0IcBV0IpJOIvCdwm7LtCaOWp30JB8TwDOqhe6WEsyAOYM7y
         p7YCFVfcbRqjfJmH78/hCsfRgBr+AvO70Twcg0BerdFF7A+C4a371cF0snX1MRfzpOh/
         9Ifw==
X-Forwarded-Encrypted: i=1; AL+hErGqwwthiaicQrBCT0+vdgUkteW+L0HSils0q6VIaLpMdVZk/voduIQ090s7XgjtneKVn1vTz6kdfAsAaw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHSFNP2qku8W9KszYAxzqmr4d8XUrkRSVQYGYEjgxung3YhMc/C
	YRgal/b8G/SnTb/Vp2MQSSlZUSejb3DoARHbSlzGhoLwr9uIWOFiRBnMfzV/B58l/ZiqHILTadz
	uO8P1n5K61dbLX5QllMN/0vIdwbN8DGc=
X-Gm-Gg: AZFdTZdvzRQhTO4G8HHpLmXuVumI9Xqr0c2I6TXaMKvHWC5yD1JlNIdh++WWbS+vxJN
	h6La4fSdL4nH8izRk5bDkD8eaq4DE39PMDvqtVnp1MQpLZfbAT20BlgZ4C+sH6IfR5dOcQQAcUq
	sDaH2CqDIzMaV857mnmy9a4dKXRhdMBv5cHfPZYDnDrVxQERTtkGU1ayMkXrdxoRHO2JeAxr4r/
	wNoCpvjwdey9hL4VpdrVwipYQQ2e9dwHgPTsX6e7t8Cx2rrcJW9s6xT/hoFqWoQIXfTI9RqXc53
	RoeEDxiQvyETNq0TH8Osa0kkgpglJKHTyin2LAepj6KcVi+iyzKIuB7HK3TKHEeUasPidPxerQk
	pJLdl4Hz9TZNgZ+BczXWfnEKnTP06phj+VrXeGx/h0a2PBZBU78rzSf43PG6WV8WOFjzj
X-Received: by 2002:a05:690c:397:b0:87e:645c:182b with SMTP id
 00721157ae682-8b76fd6afb6mr7432777b3.26.1797087837246; Sat, 12 Dec 2026
 07:03:57 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-max17135-v2-0-83c7d4e04dba@gmail.com>
 <20261209-max17135-v2-1-83c7d4e04dba@gmail.com> <179685379813.65207.1340494861916028450.b4-review@b4>
In-Reply-To: <179685379813.65207.1340494861916028450.b4-review@b4>
From: Michiel van Beers <michielvanbeers@gmail.com>
Date: Sat, 12 Dec 2026 16:03:45 +0100
X-Gm-Features: Aa3M54pglJBo3MosaPJLJhKw3gZ_YWPERcUIOWCjr9w2t82YmrCkJuP1qxYCv_A
Message-ID: <CALcvxfEHg6LO6CHNg5An0tVAuPY8bkbkc0e7k-KwvaPfQVDy=A@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] regulator: dt-bindings: Add Maxim MAX17135
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Guenter Roeck <linux@roeck-us.net>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	Andreas Kemnade <andreas@kemnade.info>, Pablo Mazzini <pmazzini@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 11:03=E2=80=AFPM Mark Brown <broonie@kernel.org> wro=
te:

> The datasheet shows two pins, IN and INN:
> [...]
> which don't appear tied together.

Good point. v3 will keep vin-supply for IN and add vinn-supply for INN,
both required.

Warm regards,

Michiel
