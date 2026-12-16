Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463675;
	b=TIX5rwy+pmA0cpqUT8dhsM/DWLNtjJHQ+8x2StBQZy0iZwKj7bn57Xi2dZ6+ET2kxT+M
	 pDuaggLuIxqHwaRzp3qNPTnZQ+562bjEBe/P6WsI3jdn1btGMKbf56S7MbJGVuyu65MOI
	 aGCDTsziB6jvCFA3tmgV0XSjMyQxBTTwda88W0GcWV1660jOUTVsdyqpzC2CUaAsk/oWd
	 dCGyUAfrtTAyHt/dzZOV9x3nHSIUsUdo5gqEKMps6ogS9OWyeIAI1sRvatFu3SYYDvz9Y
	 fBCUgZZKInVjhgITC/fQF/sIq4/YeWT3LIYBSQ3PLxI7AY5r2iJWqmwYY4j/+dB5fVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463675;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1BcNEH4UMmT6Wx8DIqxyHZ24M84keYXgcadRY8bhBwc=;
	b=M/DNJ4g/GYLKIzUpmHGU8GfUTr/MIqbFNQKzyucEy/uxRig1IpP6ii6xbWj3fL0mybVZ
	 uXWOqLERn/nYPMZBFdyKcibaVnhBT8J8sxir135UIaQ4RPSs6ynw+Vqby+7dWpVkMjnBJ
	 lzlZKgQwlrcnFU9/Dv0ZvQ1sxtKLvSWWfOA1ILWbLjj+Tj2BCMo2c770aDcVFHllNQb3K
	 HARc6Nv/xNF0h35R1vZstSc/6wySY8oRukG9ukqs8XVyEuUJnmjaeT3xMjkB05W69075Q
	 S5/Ty9d2KXBrGLEmzVBnH1XbRzcWDSqWoQU/q7TNDHwVjOdO20Ce2+N7ePZxzF9qM/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GlhXL4iq;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9576D606A31D
	for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 23:27:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9576D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GlhXL4iq
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so1737405e9.1
        for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 15:27:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797463673; x=1798068473; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1BcNEH4UMmT6Wx8DIqxyHZ24M84keYXgcadRY8bhBwc=;
        b=GlhXL4iqh9zfMnMRgbKPCtYCr4eBBrSGUjtaKLg+4vP9EeLHfOL7NF+eCoZSmkw+oS
         6pOLZoyn8ZS/vtimcr+YWHvSmrMIPwpZwkS/l0afaN27xEthVSFHxQCv3lcf7R2MCev1
         udoF9n3RZTQWhOdEk3LRtJTD33VidhNRi5fRfj92Od7V4Ms/Qve8umm9Rqwq+uru6nH3
         Njr01hfMW6Rs9hhKm9T5mgPuisEvhF+BH4IogZ9hHZMx2+6CGDWZqnus7Vjg/COz6Fzw
         ng4MYBGC2ypkAS8TUiZNRp3DJDG8a28f3vTFbpQ2CG8sHfpyxYa+c13uxk1ei+j7BcR/
         EVTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797463673; x=1798068473;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1BcNEH4UMmT6Wx8DIqxyHZ24M84keYXgcadRY8bhBwc=;
        b=r3r0VzI3fen/H280nH96/L1tb/EuZ+sxgKGPWm3uB+ZG0pD2ieJzYGLh5KTMcf4zQB
         zrua38ZoxeUI6LfcKZuoEPziC5F3WP0SKDcgC89IdPyWH5Gnb3aTuCK0hk7sO4HmpkUI
         eztcM06j1uDkpWWZ+mSYTABWEf703s4vNKUf5l80gS0nKwF1LhfwgqMo7dVRF/mY2qEM
         6e6oNCi4PVid+qpi9/IgYGcIPUkWRXT0CnvI5RktYXQ/eZpLmsQeChEyrMVG1hu7kEIj
         owBWPhUFeYzsguX/tcNXc1bpBMVwE3nd24TJH6T9/GcaQod1x3qViEgQCtb0FRSDuV+D
         lu1w==
X-Forwarded-Encrypted: i=1; AL+hErFPzagte2n00RT0TmntMj7C9whpyDLxOHnWW5HDS7iYAR2fspSat3CYsHDYLYueIfKCwCuF0KnfTaWvIw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHIdLdNJxVLGWV0Rgbhb8L8oHAV4sacq08Rp0GYNwuGiwZGm6cm
	5OLxtgVUyv5ud/8DZXe2yYidff/J9kNxph+HUBceDc+KYD1tUGyyKRJr
X-Gm-Gg: AZFdTZegpMrjzc825gc3OKgfwZdUShFvajzz8VeYxKrmESp4JpByZt25TUy8iTGiCRE
	by96/lyQJCIEbZE/5ZNM/yAnXdbw1BbP5mldzadtisJUfpIPn3zsYFhR58srtEVO90yVCXCxbA3
	iPJb4+B3rTQCGiKTqCXcq+vVpOGaDHxyYm0mukCIiALsnkX10UVJAtm+B6D/NX+4etG0iu9kNKc
	ctLFl4KOZccZECyOWn7P4cwR1BS0ogUzniizc0OFNvZ/JafX9dyxK6kwALZ7XRtb42/d/8MHaOV
	ONtXK1dX//BYtFgWyQqpnqxzh7+BeWaN5rBQ/oGVed6Q8mO1Rdd7ExeVDXdR03mcL9/skQFB9yi
	jahUQFCXbk0Nx0MCxFXDJmsYdRf/7vOjRuDw6JqxYeW2XIX52vgr3bdi0dcsn1TokmhLLvLt3P3
	piQyfPMSkc2y84BEeJmegR5L49NBxYFeIwgRpQkJwIlDES5/yy4ouHFkzl4V7/ASULVoGdpETMp
	SpAXnLnYBNzCmvBPfjrRaGb9keOKp1QBltRln3+k1GN/Z9pq5dpJfb357qgZG2YTdYbxnLe3yW7
	0HXsfd949Pm1E/cJkXGwXKJ3zsGaaES/HEVPXm+jyY+m/5zpU/T85aWwSxJDPRuf9kcBPu8DcPv
	Kd/PWo9mNXwdpNf8rNmbmyFit/U01kqY=
X-Received: by 2002:a05:600c:4e12:b0:4a5:75d2:c104 with SMTP id 5b1f17b1804b1-4bd9e0ce497mr127845e9.22.1797463672793;
        Wed, 16 Dec 2026 15:27:52 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm8464629f8f.58.2026.12.16.15.27.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:27:52 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: linux@roeck-us.net
Cc: killallthehumans@gmail.com,
	linux-hwmon@vger.kernel.org,
	sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH 2/3] hwmon: (nct6683) Register pwm attributes through the hwmon core
Date: Wed, 16 Dec 2026 23:27:51 +0000
Message-ID: <20261216232751.24497-1-killallthehumans@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <48094146-51f8-48e5-98eb-8dfcfd687058@roeck-us.net>
References: <48094146-51f8-48e5-98eb-8dfcfd687058@roeck-us.net>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On 12/16/26 14:36, Guenter Roeck wrote:
> On 12/16/26 12:42, sashiko-bot@kernel.org wrote:
>> - [Low] hwmon: nct6687dr_auto_channels_temp_read() sign-extends bit 31
>>    on 32-bit
>
> No quick idea how to fix this. Maybe restrict NCT6683_NUM_REG_MON
> to 31 on 32-bit platforms ? It is a bit hacky, but I'd be ok what that.

In practice bit 31 can't be set: temperatures and voltages share the
32 monitoring registers, and the boards with fan curves all report
voltages, so temp_num is at most 31 there.

To make that explicit without changing NCT6683_NUM_REG_MON, I'd limit
the loop in nct6687dr_auto_channels_temp_read() to
min(temp_num, BITS_PER_LONG - 1), so a source selecting a higher channel
is left in src and the read fails with -ENODATA, like other sources
which cannot be mapped. Would that be ok?

I'll also gate the remaining template group on have_curve, as suggested
by the second comment in the review, also in v2.

Thanks,
Darren
