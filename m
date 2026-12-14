Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235281;
	b=HKglA7zwT5C2sVbAyveWYWrl6RDyvcz+dQgh8XUMyKmrQ2N+JV9Z3tmRwhTzd5jV0n3S
	 FkMgnpRrnhSrTaEVUnTIQsN80vd5rSU9M6ZIo8MLMaiNxKZYu0x+u3QEEzvNk8yt3wNfz
	 rhMh1YeuAgEE33ikZ6pbrFGMz/3x6bvSnG3fY/GcWQkHnFVYlX7zWWjAJHzNtNj7hsBpZ
	 qSrIL1QTT0JD3wOaK+05a4tTly5CxTQIO7QZHegwP/fgRfCxvQQcD3fgedJyRGORCFR5g
	 tG/0E0tAAG5zY+3Lxx5kUlQbBf1ON7gTEkCciT2Mw8mwFwHEJeH7lNrvjlZO4aoYuAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235281;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Developer-Signature:X-Developer-Key;
	bh=nLJiz7BvFcHxpllMElKmH9fKDOoqPyNww95cTY/ef44=;
	b=gcK4nIQgpXHu+/MBXrKm9HMXEhUYxQyHmS2CQBvCdRdkF3o8J7PpVW4Sgzoyima96p0a
	 23CxPlG5GySpBLXI79H2pXvb+6lWelCeE3f1rMenkO+P8gtQRcHGg1uNwhCN0DcChI+DO
	 2koowTQVrK6kwdu8S2+U884LqH8igkpNn7nFOvNv8XB4hwCBp+oD8r5GN+b7Lo8nctCCJ
	 SgS5MktHIDdyNFHpExof3m+08Vni5B3jM3k7rWLxolZMuuJTLK8/f2h+NaLeIFZ5HXKIJ
	 t8vbbYslOM+IXGG5bJdTZ3Gj1/odTF/YHJQYSealgS4AbXTwcHRtRwb4yO2kvi9bPKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xWYNibts;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C37B606A31D
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 08:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C37B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xWYNibts
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-33e5ae86ff2so377968eec.0
        for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 00:01:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797235280; x=1797840080; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nLJiz7BvFcHxpllMElKmH9fKDOoqPyNww95cTY/ef44=;
        b=xWYNibtsnoc2zEaboIIfFpf7AYRM1HVWzRa0tiA9p/NzyvVERzaLMxVxNxdEOw9gyS
         Eo3gzZf5uTmzArtuxVjpxhEqjw/A6X8DAKCDyDbxqi6nsYUYfrKgTNSNcGBpJNj9ibev
         yOjqWjeS7XVhb2Uv8VazrcDezxDYWaM6FATtAb/Iy6JRcFvwdN4sMS/VAGgidDOlvCzt
         VeX5vlIcoVWhA3+ZoCAfkSJbg/ynSlVtHIUflPAqsCMmVljUFDJ+BtmJeb2Vs2waQ6mX
         w33qz/xto5j6CU4t9jO/UrReuMXbuALLF3I7KmxI9YjTpB2wHtiUwcI1XOO8P27SCYfd
         dggQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797235280; x=1797840080;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nLJiz7BvFcHxpllMElKmH9fKDOoqPyNww95cTY/ef44=;
        b=RSbNh3fh8iK2KW2dkqz1x63h6eSES7U0J9wAuVN/7hJyb8HuC4Llc/hkChtQr4GlBo
         e3JyufC8CfveDGNwuyo5xIUIDA4uLuthtlXdToF9+2c1skilgkY4W/FKX8bogr36TyQ5
         MCiA7PyAr+aIy8objWp1u/aPd84fFGYFPvvQX+HtBD79dNas2bD9zt7s7iJWI8g6ss9P
         l4Bzbi9BUa6qAdeKZAdXAd/1ET4XJIz0UwGGx+mC3QKShbjOQ2xSVUS1xG7yS9GK9Zhd
         7ewZhV0recjHkiac5GJN89yXCkQioWZGdRq7cre9S8Iub/8oA9bYlRn0lljUqkgeroeB
         7l/A==
X-Forwarded-Encrypted: i=1; AL+hErHrO9Al6hgi6UNw6u91IVcbRmtmVy7gbucWvVP/sDWZDZGsaf+3Syeew4D9VTEM5V8yXsUE5R5yRIWsOg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+63g90K5xMHXVcymFpcVPPx8odxYRGXWjPBLNMpzbq7uMtmPMM
	0TkfrAnwQ6bmZPxZEyXMtU0gBGVBhtVPrSRpkYQh5o2K0mMwjGL5zTL1
X-Gm-Gg: AZFdTZf5x4gVKbqhsY3oSfKqJUPZPRA3I2lLnYXcI+sYvBsleUUgCt/3AMCTrbYh15j
	odZOqtEVVrMlipKIYPmezWb+D2ZbMyoV+uALlDidRHwH5BzpPL49caoQb1qpoPS4kvY8ADPR6u8
	b7Ps6liNU4DZHwCojru/lYoc1DKeb7Vbled02UELHWEcvDu/EjVjcZOdPh25tms/epefFG+CnM4
	1k6LKSt5R4nz9eSQ5blsYxth+iHkdmoa2fWgTpoo+1qdlqvvO3iLYnMyOavRmSf0JspFuaMN4Ct
	GKshLu9SIAgJBp2d284IxjmGg5pnzp/YE4iLKZIeFPH7CNpbwjGrSvdfFKSrgdkusmwzP3vBgoA
	xy1Pj1smmU5qKba/nXSk05wdt6w85R0NbUtpy+zlBv2/afQGdwgqJL0LuJ645SynAhFsNPKktWi
	FCaGgpr7Ak87s89Ibk03+11NewCmzuuKt21vp/vq6dMuQuVjPb+yHCnkFZRcR3gcj2PU3BKZWKY
	BeBc0ofBk/PJlJPHGpIBwhgVGWdlqlvrC6rYeNx/pZb1KyHLvwcjjNc3n1S5LWkX2KzkuJsOmXh
	fA9tBXk3NtFlNo+5ZAuWEHYAKv7YK4v9MP6YVIMNFnHIO5DMkwIgAa7Q03TM0VWrmfX+k9uc2JA
	UdcLaodB3r8R7EAj6XtTjjwBYpz8tnESmRqtBKbXhU0EO48FwY/Wi
X-Received: by 2002:a05:7300:72ce:b0:389:c077:ce9 with SMTP id 5a478bee46e88-389f6315cebmr7378193eec.10.1797235280179;
        Mon, 14 Dec 2026 00:01:20 -0800 (PST)
Received: from [10.54.241.192] ([108.241.87.207])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ab3f0sm23375514eec.11.2026.12.14.00.01.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:01:19 -0800 (PST)
From: Ziqiang Xia <xiazq123666@gmail.com>
To: Armin Wolf <W_Armin@gmx.de>, Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Guenter Roeck <linux@roeck-us.net>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-hwmon@vger.kernel.org
Subject: Re: [PATCH v3 0/2] platform/x86: Add Emdoor Intel EWMI platform
 driver
Date: Mon, 14 Dec 2026 00:01:14 -0800
Message-Id: <20261214-emdoor-intel-wmi-v3-ping1-e7ee684ce5e0@gmail.com>
In-Reply-To: <20261126-emdoor-intel-wmi-rfc-v3-0-7dfbb70f04a9@gmail.com>
References: <20261126-emdoor-intel-wmi-rfc-v3-0-7dfbb70f04a9@gmail.com>
X-Mailer: b4 0.16.0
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797235276; l=121;
 i=xiazq123666@gmail.com; s=20261113; h=from:subject:message-id;
 bh=nLJiz7BvFcHxpllMElKmH9fKDOoqPyNww95cTY/ef44=;
 b=wxLtN9g5untrJ+U/MOFop95fLmmxuCKgP7ZQk6d7USgOTSCg6l3nr15Q80h5t76WxiUZEzMXR
 ZM7fIuqhXx2AH07aYm756mGkGTIfH1N+4VhEUtdKVrqFFYHUuA20pFI
X-Developer-Key: i=xiazq123666@gmail.com; a=ed25519;
 pk=mrJQOUoyemvqamFAwqXZF59Z8eZnI11ZI+BEtDNxq7Q=

Hi all,

Gentle ping on this v3 series; please let me know if any further changes are needed.

Thanks,
Ziqiang Xia

