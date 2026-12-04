Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397277;
	b=N21TU7mnuMUMJSB3+20aq79DssY8HNzzmdyQHCbXe1eUEJq0IDs6mjWboaMGp3lMB+bF
	 8i/2AoUP6EHPt7hKCM+SMuyss/UYV6oCLo/oxum8yH6b0SLEcPx62vA4nfm9HVsSVZ6f+
	 pv1UPPXipXlsafGCT4JEbh6/562CuRUg+rVEKsI2qvcCo+374kiJ/LQmqFs4+EqCT1Ryg
	 FjWrjbdoMozbWCx489VMjFjalz38Drk6oU/L8PaSG9i3fdJ42n+5zWussFHi/nVec9HJt
	 e2FjnFIEpaBq/NIJKIBNo2d5l+1QvmKb8/wfODNKofys/al+s1ZmKsR5k+UQ+FpHCvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=PGbMC7z0jn8x6259xbqZjmqozDp7Y2S9o/1mWl9WV4A=;
	b=qWGnvHVjN6e8Dlfk7QiEUJ1xiAa7NI29uzlIu5ADSKDxjkIbA8iDcQIS2XtB3YLAcSCI
	 MAI9LIRRyuAZsgBkkV7ABsY9mBcdWSAgbX5N0eGminaPAvTNGsAgj7i/OIzn64hck3tOi
	 13HpNI0750E7CP61rrtOrUkGaWYxdkZhtasdxnHYfpjv6+GkXcA8iKNDMZz16SOM7jWkP
	 vj1cC1KPxyxYXVOAij+O0LeRSe4eo/T9Ml1cQ9neikSTpztEnn/9XD8TIjj/+RWQg443r
	 zt60A5i3yiQRcXLEwYfwOPsmAh0Bv9OGlBx4asr2P//9eHA1v898EeZgeCLPDjciP1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dn09mabp;
	arc=none smtp.remote-ip=74.125.231.198
Received: from mail-oi2-f6.google.com (mail-oi2-f6.google.com [74.125.231.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3293606A334
	for <linux-hwmon@vger.kernel.org>; Fri,  4 Dec 2026 15:14:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3293606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dn09mabp
Received: by mail-oi2-f6.google.com with SMTP id 5614622812f47-550f311b527so456100b6e.1
        for <linux-hwmon@vger.kernel.org>; Fri, 04 Dec 2026 07:14:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796397276; x=1797002076; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PGbMC7z0jn8x6259xbqZjmqozDp7Y2S9o/1mWl9WV4A=;
        b=dn09mabpKemRi2vbodWZkjQZluQzosmrrsyeTMJjQ3QSFBlbhXahbFyAwjE1Xc9+D9
         GrpNTnmAiCaSHD2eOHMxtFXuhQ97VOncAxCSXVlt0zEJAzNsvPiwGp3o7lroNIsZFnMM
         EhHnzJO0rycirXuAK4L6tXZb2YNprJ97Djuwd4zAISKEggylikom2GeVFIb8hpCcX2M4
         PZnUUyLHCQ0tzqqhJNyfRxFm0+5Vx9pOwhpqSvEebnTuFEJl6gGeQkwxARQ6zbN7geSy
         noJUwVAXQx+aMVHTFuzzghRiHtSxr5w/XerQ6OupYs9njTORoU6Uu+j4zgcz+6sRDECJ
         XDLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397276; x=1797002076;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PGbMC7z0jn8x6259xbqZjmqozDp7Y2S9o/1mWl9WV4A=;
        b=RTUAs3LI9vVyPlvXM31iZkR0u9uh6J4fyw5hkAeYjtyPfFNyw51J3QflLM9rcdP8HM
         3kI9eBp8oOw9v1SNu7K5Dk3k149PzYo+6jkUYyPA2/e0H/bQjDGuGxoQPIc5pcE2nbl5
         c4en/cIuPHW8esH0rYCdNFjGfbWzZg2o73F6E508mzHh5dO+M7uRm10XWnDpXamzWB34
         Wo2EyXriH44km+hMa0GYP5N7Vril/L6DKz+32E6mp5tYqXhFJgFmJm/yUYq6KXI4gRRO
         vUn7wHkc0L9c5/j73Z7htFcX12Ou1/ykjm46IVsJ4I7gXUgzTd2hh2WU9mEl0ovUFpcy
         Pz4A==
X-Forwarded-Encrypted: i=1; AL+hErHCE7Pma+xvgKKmCEETVZ0D1iVaaWINXRq4i9i0sogyn4Ib0jmY0aMEhVOmk7Hpea0SM1ISYunrw1/BKA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/7mQfnCesJzxZlDG2CI+gqmsi2dHa2fampqN9HQwB+pIkuoNCj
	pn/4TZbfwe/ayUxDEBFDrwIbKI6VT4MEuKXwhzKa8Lbs7pTrqLJSiO8/
X-Gm-Gg: AZFdTZfGzeyNODBpEmNUOAMHpWuwSRl2OYY2xzkCyVhEhc/8+ZR0wWRVhj6DJhkw0VI
	s2v95NhiyYb0ruvllFxy3ZrQiVxdzBGiVI2Gvh6ubcAL73RvKbuaxIZyommOVSpqzTOd1sJLzsO
	XUq0ho9xRhONY6QXfzxV9UySrLJqega19QEpEBqqkYlYaVXU4qXobhUi/mvYtyHlEqQZXmLn34w
	quFOy2/w4gB2go/GtbT+bG5WhmeqtFrAeXATan8EgY5HXQeQ4DkgwlpK9L/1Hl9nYuGRtOfR5Lo
	2PoV5qeFiLDGIYHZDaCn80RFxW0GxIAW6Ho4FMbeu3hVjZr5LfdMAr7PwT/AtbLdIpVvE8LEOe2
	hClSMa5/1dUDph7wG7xpG/CnALp9Mo0IGw8CcWVGSUA+j/x2dWgG6rtPtaRaPCUkcOBeS78eHkG
	WV1diwNTiWSbRt5jNsBtZbWVAOnMQNTMmPCJ/ZW+iO8t/TqLJHKLeRiYdalPWpDF4+pnkDsrG0Q
	jNBNfZspmGnM+romrACpobVZV3E0Xj4hD9lEjuzzCBGxFasIIf/nYVXyZjJ45PG6cbtketeMq5z
	UuSBStw6wEgbny6GR67e+l+LKfnF3tLHS7cbB2TI2lHvOA4WdfNZjpc+3KxTf7Gzcc/eyGNo7no
	+Zs6834Th8qROczPHtoecYoNrC5NwttP3jroJtEiZbvRvJMR6UJGMHhchzYIJ+/F2gVODmvpqyG
	wgJLeQdIFX
X-Received: by 2002:a05:6808:5396:b0:575:39f9:df77 with SMTP id 5614622812f47-57f20892013mr1887539b6e.55.1796397275668;
        Fri, 04 Dec 2026 07:14:35 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3bea3f0edsm1730972fac.5.2026.12.04.07.14.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:14:35 -0800 (PST)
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
Date: Sat, 05 Dec 2026 02:13:58 +1100
Message-Id: <179639723863.189176.13371373187896915542.b4-reply@b4>
To: sashiko-reviews@lists.linux.dev
Cc: bakshansky.lists@gmail.com, linux-hwmon@vger.kernel.org, 
 linux@roeck-us.net, sashiko-bot@kernel.org
In-Reply-To: <sashiko-outbox-250056@kernel.org>
References: <20261205-coretemp-core-limit-v1-1-a7020e0e4208@gmail.com>
 <sashiko-outbox-250056@kernel.org>
X-Mailer: b4 0.16.0

Hi Sashiko,

On Fri, 04 Dec 2026 15:04:36 +0000 sashiko-bot@kernel.org wrote:

> Can sizing pdata->core_data to num_possible_cpus() cause high-order
> allocation failures and excessive per-zone memory use?

The order-4 allocation needs more than 4096 possible CPUs. With up to
512, it's at most 4 KiB per die, no more than the fixed array before
b89e1255c92b.

Guenter, I can switch to kvzalloc_objs() in v2 if you prefer.

Thanks,
Aveline Noir
