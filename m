Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796545285;
	b=16bsfLypZUFJ+TRgID1bd2rLJzm0GKoQ3KWMw7oyUxNAfsk3YvVsFDKj159JBuLFlpIJ
	 9db0+yqAVJoPBXyLVP8J0EXx414rV1OoqwZkesMMn2ddz+vqWjFeHmwZo6EL8cA8KGAjs
	 PC7UFuC7bSv6HUllxoBRGwx+zSiaZYtxAT6Xbo/lOaE1eKUGI2WQWUaQLU62HhGlkd8Vc
	 4OaTzreWGkTJj927+NB/G/rxXYn4VWGuU4p0o7NBMqGCxw3JVcBXZ4BBros88hHzfxX6X
	 4jrfQR9DGGZGG7j2sy5AcU4QeheHI6lz3CrJf45N4FenJZtH8el8N5eF10RnBY4MObQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796545285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ttFCLqrur2Ut4NQvnSJIIGZih/D5YQ4Jh7/vUbbY92o=;
	b=QccXaENVjE/TJl8q0rplisUxt3/JxbjwRZRF2qu7OgE66EwAZrfUO4Mng1aykRimvvWq
	 eQK12SJOm3GWQInemyJH5fawvVoUy1B//BKtjEW9F6/tFkeAMWgK89sDBlD9Q6t0USLIs
	 6D9FTWTfkeV3yaSQ+lNbC55LkJpukNkS9HepFiEjztIO96LcYDjzj2PziHVevVKTgZJZL
	 dOSUGG6Je0KX+8kvKWdVzykWKNjTArxLAiTuwv0APIJ8TJee845V35cKXeu5/7qeqG+C6
	 wyW13gpC10RtE6Rmp/Dv8xt9V7+QPgvfoVcB28jes4He94EjOHJLVdIAbXdFj3OaDWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qet9Mr4v;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 780EA606A31F
	for <linux-hwmon@vger.kernel.org>; Sun,  6 Dec 2026 08:21:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 780EA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qet9Mr4v
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so2544801a12.0
        for <linux-hwmon@vger.kernel.org>; Sun, 06 Dec 2026 00:21:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796545284; cv=none;
        d=google.com; s=arc-20260327;
        b=SUoQaTd39iCmeRGBRZbfjjoa/ayxyoMojCBLEB0wqsBhM0bwUEXl7JukDfBSfjdXmw
         imaJelxTpuza7WFoYXjMKFpOQ3Gcf8PpqyUKcWFRzngqWRvASpEq/vSlpLGPha5tNB9u
         poakZf35TG9ubjg5HULHoNj4zc9f3RXrMPGzfiaVNAvodHFhbFz+nP4iw6YA4YzaJvIQ
         kHMH2nKWTvRQ47dM7K5u8b7fU+1Gu/oy40utP6d3GbA5vtQ+TMm/L92mdE3fpndUmZAD
         ATc/2Co1p+LV0Nbal8T83h6xVqt790vyfYbzfFr+QVl3PPXm2QxkQw6erSSpXJeeSBrR
         nYEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ttFCLqrur2Ut4NQvnSJIIGZih/D5YQ4Jh7/vUbbY92o=;
        fh=9Xnlg62jc19JDA8LivKReoWDUwleXKAjO1J1KmEptpw=;
        b=ArmVpy5kmFQEOkr9ln6B1/fZz0z1XMb3mebMzxWaPuc/0IK3hpbAq8OrB4vCiPz3Q5
         UL4stoVj8N0NjQ7RnUjF8DDe+nF7NDg1za9KwJZerPWAiSj1EQzYi+89vwZPGBV1y+8F
         h1oFdNU41q5kQ5qv9ArGwnt41G2CAUGUqX+JPRN2cmz11TkVQOMRpGhFo+GEdjaNYxcO
         pMm/aLDaYbQXSyfFmIpZ6Hz+AJKJHuggSYLFMa3ybTcSuPgR4jIEnsbm70eEfQBMd4f5
         Zas6lgCrzwi3FWrdm5TRbP97lhcAvCp5NrXISPUCN33Yn6FniHUleBrzZiYgXxwgOM9U
         eQHg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796545284; x=1797150084; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ttFCLqrur2Ut4NQvnSJIIGZih/D5YQ4Jh7/vUbbY92o=;
        b=Qet9Mr4vuadYIv9dLlen8EZ5Po7hWWmjJP0r6ytXrq1W27hYaRHlMaZ9KBYEtUMnLY
         RobPIEKQ64/NuVFzPOSsIZQEZb5SZ6sLrcB7tQFo1Abd2V1JftkpARe0hmIax1yWZEUh
         tqB2v8H31Yurv07LISKpLwdjNuyUnSTMXowEqzVQlnA+D/vHmfAWa3CU1UlQ7YA9h4iO
         s9p2RGDAsG/TRrg9glYsFeIMEwn1dqlaRHmO5NZM4JHhin00PlW+mXm2Gaeo2/pWFRbx
         4S4USnGtQdpCR2FTQNOKUfhPUKLytxd3HLLkfzZmHFH+gceJmfndqV2x8V67c9l6O0KM
         isPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796545284; x=1797150084;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ttFCLqrur2Ut4NQvnSJIIGZih/D5YQ4Jh7/vUbbY92o=;
        b=EHeyrBcJXd9q/cZGbDo71r3O8hdY09GqVt71V15UCXDiQ3LPDnCX8kwC23Tpa1nYnU
         AWsJ4Mu3J6k+j9ksGQkhFkBwh3E+vdoJ5kpCM6gnmylWBPLfrcuERKnUhueIwS4HVx8u
         BjFzT+yQLHJfFCQbfwoHRDagWmH3ZahNqEc3rm4215qEhwy7z6+HmU1/7kHwF1ElbTBB
         57UQah1HpS6rsRtehP+MhHI/DbpqYg0v5x+bazYYJWzZzO5cPNyRIEjKjfysAY9gdU9p
         QXSjvzcXpuw0YslWEAddb4ubycePXGB1q8RC9jZELjpxCr/Fn+j/5TngdYFcggqeIYsV
         nXmg==
X-Forwarded-Encrypted: i=1; AL+hErFO/VKN7j/OZ2lSCZAnvBlExa3Yb+xhvu0YWAkmFH4/hMQFfPfHOhNdFAv4iYZIHciNnxlpYqPz3/M0VQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG4DGu9VeJH1U/ADhra710bEjZBZK9W1cjldRxDidpS0Bh8yfEy
	IvKZ94cnMNSq/V4ie7UAaLN20efif9wIFTZRUhV1c/epwEfEnhA71vQG3WqjCc3WMrGU1CfQJrN
	4TzDxGn5xwfQD+E73iByuOgONHtUY3KcYD1Wuw18=
X-Gm-Gg: AZFdTZd3hQPb2WhIf4X2ToFqAqdjUpcNHP4p4+rNayC9Jg6azIBnZK0mEWRGgZkPHR5
	GJ3RG+DOfdjSuKyJXSvgZdDY/81768ubsVk+AhaJaxhvEnuoJpfwY/qqQK7ecGielIiaadA2VK8
	OiXLc9LMvzfs5ps4sXrAYuqwsZ8u4L12opMi/kf3ydVoLKtgH5UDa4wQVwa8XOeu+SMh8XzqdlA
	0Taqz23UIssueOOw14+Lgdd0RM3VXNn93zyS+LUjJBP8n2oNTewE4lsfx+/qJbyFPdQbKpl4mvh
	kwfJN2/z53Zpcp443vojMk1Qm2Hh1S7Mnn+mAeTenajb9sFN97opXMGvvel+Y1ch/XkrXMYbcfg
	ZogaHCICNjsLVdsjP+rAJpDOLqcx9H0GmAyk=
X-Received: by 2002:a05:6402:510e:b0:6bc:91a2:2d24 with SMTP id
 4fb4d7f45d1cf-6bcc1643a4cmr5483546a12.11.1796545283551; Sun, 06 Dec 2026
 00:21:23 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com>
 <CAAOJLPG=ryGbG-78Vxf=PeQmX3v2fGr1Hmr29iNn7oHyi0hjpg@mail.gmail.com> <8f39583f-b741-46c8-bfa0-984d44f4e680@roeck-us.net>
In-Reply-To: <8f39583f-b741-46c8-bfa0-984d44f4e680@roeck-us.net>
From: Sander Speetjens <sander.speetjens@gmail.com>
Date: Sun, 6 Dec 2026 09:21:17 +0100
X-Gm-Features: Aa3M54qudOqB_Wj9SMtcl1CMzEyl8qgSKknl9qcq1TTEmQFtkGcM_JT8IL2PHxo
Message-ID: <CAAOJLPF-WW58QQ+dU136ZZxOKqBdTukz29P_yyNb_HraCAer6g@mail.gmail.com>
Subject: Re: [PATCH v7 0/3] hwmon: add Raspberry Pi 5 PMIC driver
To: Guenter Roeck <linux@roeck-us.net>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Stefan Wahren <wahrenst@gmx.net>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-kernel@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	Peter Robinson <pbrobinson@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Guenter,

On Sun, 6 Dec 2026 at 09:08, Guenter Roeck <linux@roeck-us.net> wrote:
> This has nothing to do with preferences. I said I _can_ not apply it.
> I did not say "I prefer not to apply it".
Sorry for the imprecise wording. You are of course right, you said you
cannot apply it, not that you prefer not to.

Thanks for the clarification (and for the Ack).

Sander Speetjens
