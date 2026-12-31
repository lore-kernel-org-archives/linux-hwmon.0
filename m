Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706764;
	b=lolh/+hG2j+FWznxH86JvzE4rAQFBMxvcS1A0NCBuSvJXo93UvAPfOBq/LnY40yYE/NC
	 b8WcoTo+l+eIVVso/jH9JA0U14KHUdgV/TWNy2KS8MAci61LH4Ai0dt6A2Gz5JbHTT2aK
	 caqn7xWqypyq46LJR7MU+e/FdjkCOGvbPri5RVWFOpQASb+hxkSW8cHx6SS6lkwB7HQLk
	 qj0pDdi0z8SPlYZIS4MuEb2Q9gpeMdyWiHl8F4+19Z+D8pnSJmTEjR5hqBfaQsa8uJkOG
	 cxfvu3xT2GJPu1YQonbmNOVYQIaOFtQWFdamuhIiIePylTkFBWOFgCZi0n5ePe/U85g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fAf6MDXxcDmZHESz+6SUyhKuDusaRvX6aNgZnWiseRE=;
	b=mok/kaK1oTw0I2fTCxWMn7x5Juewbf6qo3w4+k8Wz2wkVoqRnH4rcws4WZmCoxTWBKIr
	 RynIfTbXfloGVRuex8TroG+jbQKM8WWBGPwWVdvQFX6SJTA122D7U9SoE9eCr9T9V3Xeg
	 5GM2Sw+A8P+LhuCNa1YGWkhUnNYph/um+Zn1zPBxnmV0l6nh11v9RLWHyGmu90o122LDq
	 DHNiSAmdgyC4clc+ak4Xms9XPljdDBVeGynSnMxpERva6nG7lMHSe59ODtLXk4VYaB3+d
	 +sOkqMjaNjS8CUcN4ye1M6HI9wl/NEMP+AN7MCAaZzJ1jrYQkp8sYbE9U+w2w5YRpMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R8mWI4S+;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD180606A31F
	for <linux-hwmon@vger.kernel.org>; Thu, 31 Dec 2026 08:46:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD180606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R8mWI4S+
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4f151f8c807so4774749f8f.3
        for <linux-hwmon@vger.kernel.org>; Thu, 31 Dec 2026 00:46:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798706762; x=1799311562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fAf6MDXxcDmZHESz+6SUyhKuDusaRvX6aNgZnWiseRE=;
        b=R8mWI4S+t6l7zDHCif5DDgB8CMmshrj1MGawe6dXRd3UGXYDkWLYhTTR/AFpRn3xgK
         XbaKO6P/NCAsDDobNZj16jd8EDSAGDMwgWVxKElzY3mt9PHIkwwcRQy4Y/0KWJeOKv4X
         DCwoR7Q1fjUM1ZODMCmMpnblln5L7lv68S8LR+8g75C1QH0nYHtIyiS4JPeLsZgUtvri
         nQfdva8gamwj/ZzY/a8UDxNytI17CXBh1L5EVE4Iq1uhpk28+DN/07Q0uGImxvSxXhtt
         5iMobcbCccrIa5Yd31NdKcD5cxh89in3onV3zrWzAs3XZfORwSNQZvObbSdvZbIO2b6w
         OY0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798706762; x=1799311562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fAf6MDXxcDmZHESz+6SUyhKuDusaRvX6aNgZnWiseRE=;
        b=jcpcR1eJ9Oh/catvUOKLZsABTutYDYRUqLFs3DsK4aVVeLPlPtT2jNeq7mXU57hBmL
         bCJvzH+aGgk7SwJKp81wwWirlSX/65+Y65YpZXY2G0CjM5yae88ZbyDkvPcKnyV+9bBV
         Sstb9ljpa4VSWcKSjbp2M1ajhwzoVS6cx1KQ4zku2lu9ppqxNgbYo5UgADLh9eiV9OSj
         CCI7spfpr8So3VTcfeKUAvD2vN1P9umMOKOWdKQpU4D6PHblE6XLFWoBJTLmGMOub0bh
         m4uU6ruvXGNcGDb8KF0JbkBgnPAWP/hGYLQmrOr+B99OIyxA+fPvqXRCE9Sh0yrh9Qs2
         IBCA==
X-Forwarded-Encrypted: i=1; AL+hErHUlqchaAebC3vhbe6AoIqkaPxh5+8+ol1Bvv1xFEaAgs4H4hJ9wX8LksOH4Wh9OF9l2w+zG5rb2k8Wng==@vger.kernel.org
X-Gm-Message-State: AB4q+uEwV+8lyCZYPzAAuihQIxmdgqufKdGjUZK0Dg061gUGtAEBqueG
	KLcJKjIybxfNZqOLN+wJCKvmRTvSaSM8aYKUMrcBHGjqfbmtGeVBc/LW
X-Gm-Gg: AZFdTZfArxUaW8D473eAHXwqUJG7erm/XLNfglhjnVRhoExxQPTTo07FTXpCAbvGEZY
	7kLcQ7DmqcYzs/Ma9Fn/x1j5YluDVKRctKvJbAHgmvII8eJgjoE1flFhRlDkknL8aqizmQ3aYIh
	FW1se3sHreKN2OMzyNk3IYl9mcEzPeftJzNFsr7TiRBaHI5hIv/KIklT+0Ssdx4I2fYe5mX4fNK
	zir0CKgRZYyv22jqPYXSwIWpv0iHFgeE2HeHBdkobX5y9Ja/BNeMc0FcO3xfAXNjGggxwfQMhW5
	BMNuzEPTfhBAF38GyHP7S51f5OMk8xPKWb0zM5w1rBPBlEmDp/Pn9NDiW7R2Sqhpt3sTj8fhTSG
	jQXaIbyz6ifxE3o+DEzX+zv0oNVgjMbl/i+g4XSDFLFzYXOP1Ar7h/ODe2moW6LHVK2HJcW+SNm
	TaN5nAG/hV3juknBFkDzuUgBSQjO3fON+r7ql3JsdqlASx00jH/f7OPaqGYPjaXIXWbz2WTIHWN
	ddKkMOWUxtsac1/yA3mLWmVHGN5W4Ja07qA6RXTz2tlt/nvZJmjQvam9i39RaRd2xub/6d2kcWH
	X2elU935wrAuHEbzstik7wG5BmMoAsYMZ7XDfzWxIwYWOlgmFhgY4DQf6+ghT4vk0b9N4rdL5Bd
	69vmLqyfTqXiz+su1i0aOpE65sYIp9l9dKHMgBgZ67CKfk1h1mX8I9iuLwOW+a/RuX5ZSIS5CmH
	RatnUL62EDw8gyHAVNmTJT/NuDLp/lX0gMhAWiI8Lg/uATNWFq/W2vfA==
X-Received: by 2002:a05:600c:3b1b:b0:4bd:d4b0:d9bd with SMTP id 5b1f17b1804b1-4bdd4b0d9fcmr428435765e9.22.1798706761977;
        Thu, 31 Dec 2026 00:46:01 -0800 (PST)
Received: from sergio-82n7 ([134.255.160.181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm764380975e9.7.2026.12.31.00.46.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:46:01 -0800 (PST)
From: Sergio Melas <sergiomelas@gmail.com>
To: lijunyuan482@gmail.com
Cc: corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux@roeck-us.net,
	rdunlap@infradead.org,
	skhan@linuxfoundation.org,
	Sergio Melas <sergiomelas@gmail.com>
Subject: Re: [PATCH] hwmon: (yogafan) Add support for Lenovo Legion 82WK
Date: Thu, 31 Dec 2026 09:45:55 +0100
Message-ID: <20261231084555.478649-1-sergiomelas@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261231041130.514646-1-lijunyuan482@gmail.com>
References: <20261231041130.514646-1-lijunyuan482@gmail.com>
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

Hi,

Thanks for the patch and for testing it on real hardware. The EC0 paths,
reuse of yoga_pro_83dn_cfg, and DMI match on 82WK look good to me.

Acked-by: Sergio Melas <sergiomelas@gmail.com>

Best regards,
Sergio
