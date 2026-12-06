Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796523335;
	b=WotVGKkaNE/8Yfkjo22i61dODLRdf28ZuWVL3s1Ffhm89u8f3gSGsXZldIlfO9JczH7v
	 UKT9t/77XTLK1HTp63PunwgHtwXfrS4UZEo+FTX4TP3bYEmMsOwAZuQFO6ZlVjnTd8Chw
	 NgXi6exA7vXM02aFfjU8Scv+2G48mvDDDDq74dgWxbORKXRZ1ekLRiRRMrgUrsxLiO+f0
	 l1D0FQjnnlCCEiHvuPX7MSIiyPCVU/vX6G9rzTNT6ewoRqGrXLi89RdcVLy/kyEkreR1t
	 AuNXyC9WgLblPGVGXnlwguj3LwVxF4wD64QX62u7ylPLVlLHsAXU3O6UTlXZzx9n2Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796523335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+mnkn7zPmHBZDe3hkl+s4i1dPcccozTC3tsbZ0P95iE=;
	b=XpU2xUCT+r/6NbcFCTkbYU41tCX95izez654RCNTJC23fWPUPtguZAu2tdBDZ7tsV6J1
	 rV5gUmuU64SiMhJ06omSX7j7fCFk2EWX1B3cH5vAC0N4irWo9eYt+3n6mQOX3b5AJvSom
	 JNS8ttcvbY4drY/x1M/YsCGDZQkqyjvq1dGRXSUW1QacYfOTRYNoz4+sHxBBiRwH3YT4e
	 rFPgOVwvmQKQmZTLyXYFtBbwF8c+oJbn7I0oPilR5rF/H1iCXJHL8rn8uya4mpFzNTHxb
	 mMmKN94S1nXWo7kRrAgqiaxjP/HSRXAgene+NAcswlisyzV1RPpSav8POoLOF3M/+aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7BuU2TY;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1481E606A330
	for <linux-hwmon@vger.kernel.org>; Sun,  6 Dec 2026 02:15:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1481E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7BuU2TY
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5df1f13so2512482c88.0
        for <linux-hwmon@vger.kernel.org>; Sat, 05 Dec 2026 18:15:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796523334; x=1797128134; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+mnkn7zPmHBZDe3hkl+s4i1dPcccozTC3tsbZ0P95iE=;
        b=l7BuU2TY8aC0xOjIS+s06rmOq5cmWSEaxri+WiQHr59634S+b1BIc5ADxLRNmQu9HZ
         GWByi6Y6laH7P0aRHOxcx0vJr0iBzxi5BktnMlVAA/jftEnWuKGjyKWJPNe9gOYHkzG7
         CAik/OwBZN16HIWPo1KHszUOCf71SHKsVyd4IVq7+dgl7j+3zvbEdxLn3TuAVgbDAZ+p
         Hm+pfOfrtJ8UyP3YRC5d71nYNQYvVPb/qAXWv8v3XvtffWNWqTooUfe8bkYWJxfI5d7S
         aWBJqOxCgBbHIi5P6vKX3V3/y3sb08cGAAsmV71Xlsn8qVGPIpe7Nb0IgHAKTr+yBVf4
         8QyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796523334; x=1797128134;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+mnkn7zPmHBZDe3hkl+s4i1dPcccozTC3tsbZ0P95iE=;
        b=htLuZy6CL9nO3uAuAo8wgxdUqny5SSaTDXky4B7VxqJ8sbMjojCzutRliCGYthoe52
         BUXxyjZbmYe/m8HHebFVzlxGGetnT21uJ6LckgnXTomdcCwoJhUku8sagU+TnvNqMWIZ
         2Ds/xVv7xqwj9OgL/K780y+dkw/sRyY4E1+hiV+G7PVdios9OXHk0Wn46Rhh3Jy1NKVk
         DPmTtmWV/UxxrzvbZrIdJCVrDVMm/KNKlXe5Jm0UfjhzoVQ8ZVZ91DkDTSJMA0yn1ctd
         aWT6uhxLd6+PLc7PXWMEXL7R45ZrKmXtPjYsNdoMZM8ydfuYJNYpAew89Gq0Pp+yy80o
         XJxg==
X-Forwarded-Encrypted: i=1; AL+hErFP4Gt5VfcHWijF56nyTo5b8A1nNcAr1qFQgzCdn8dLU5DShpSWlExkSjC3QEL0Ox6BjznlxQnt30jJcg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHRLdM7V63hlhMS6zRH8rrX+2jg/Od+Ebt0kPhJS0v9yeL9p53B
	qhswBg8+lreF8eVYszoVI5ZdvnRAZDc4OwxGnf1sTIf3hD7ZTE76qYM=
X-Gm-Gg: AZFdTZfKQlkzTLRcFUrkMvKehFLJCccU/sbYbkpVqHTB/M+IpPK2y8rAZaA0ItOsqh/
	nhPfX3X1iHkfbrsU7KLIaPX+EqqLpSJxNrHcIcCGKVLSI45F6D/doEQq1rZntH9CaWgbbjuucmh
	l3V2KNpyTCEISAiPAHgID4k0v5EUJrFgN+dqnHgnw3AkgevyfbQvKGLyaNqf7emwNZK+rXpNJ99
	wOSxKuXXZ7BPdvIep1iqzQUoLyRMXa0LpzBE7BDUf3frkyy75fAw7ADiLmcsONn0I6d9HpQz8BD
	R+b9CwCJlxaElbFFW23yiz0JFalb3t6ojyVc03YhwZiR95CFR2iWPkdjiNKZL4/PbxVNULPWxph
	euT1fYDQX10KGMj9d8wxyOD1OOQO1w/igl1KL9e8szBX1dSsoFtcMu3YAb/T+xg1pDfHgw/WxWk
	lRG7nWXeA0P8bZ9JLNqIpWFFjHyAyQvWi1EQvZzwSylNOuuzc9P8dtmwI5Fpi0tMAbiqKErFWTg
	2RA9f1xu0ukT+0SVVA8iE2TTH0NCtOh/bqHSji6DInAOtDKzutP3NDilmHyal3aMreUKAeJANOW
	kdtUV0ylr452X8kKfvQleyvwbuKqcNk/B0q42cUqn0DNefez7tyLF6SYaxbMXN8=
X-Received: by 2002:a05:7300:ac82:b0:386:b621:d8ec with SMTP id 5a478bee46e88-3875218f90fmr8161032eec.19.1796523334091;
        Sat, 05 Dec 2026 18:15:34 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([117.99.50.232])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm28483047eec.0.2026.12.05.18.15.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:15:33 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: linusw@kernel.org
Cc: andy@kernel.org,
	antoniu.miclaus@analog.com,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	j@jannau.net,
	jic23@kernel.org,
	lenb@kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	neal@gompa.dev,
	nuno.sa@analog.com,
	pv4k@odayny.com,
	rafael@kernel.org,
	sven@kernel.org,
	x86@kernel.org
Subject: Re: [PATCH 05/14] iio/accel: add driver for apple SMS
Date: Sat,  5 Dec 2026 21:15:22 -0500
Message-ID: <20261206021522.5225-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <CAD++jLnvvFTbeoLuX4-Pjjn8=weLJK0y1O6bC9MXZP7uSUSCKw@mail.gmail.com>
References: <CAD++jLnvvFTbeoLuX4-Pjjn8=weLJK0y1O6bC9MXZP7uSUSCKw@mail.gmail.com>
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

> I see there is a precedent for free-fall and shock detection being reported
> like this in the ADXL372 driver.
> 
> Still I'm a bit confused: is it *crystal clear* to a userspace consumer what is
> going on here?
> 
> Have you (or anyone else...) considered just adding IIO_MOD_FREE_FALL
> and IIO_MOD_SHOCK_IMPACT? Wouldn't that be easier to understand
> that this dubious use of IIO_MOD_X_AND_Y_AND_Z and
> IIO_MOD_X_OR_Y_OR_Z?
> 
> (Really a Jonathan question but I wanna raise it, perhaps existing
> drivers like ADXL372 would need to be changed because two wrongs
> don't make one right.)
> 
> The orientation thingy I don't fully understand, we usually deduce orientation
> from gravity and a mount matrix translating it such that you can see what
> way is "down".
> 
> Yours,
> Linus Walleij

I did some variations of what you're suggesting in the previous version of the driver:

https://lore.kernel.org/all/20261029085504.3547-6-atharvatiwarilinuxdev@gmail.com/

But Jonathan said that I should use IIO_MOD_X_AND_Y_AND_Z instead of custom interrupts, so I removed it.

And as for your orientation question, I can't really tell you because I don't know either.
The names were taken directly from the macOS driver,
and when testing I wasn't able to get an orientation interrupt at all,
so I can't really tell what it means.
