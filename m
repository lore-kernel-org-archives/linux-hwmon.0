Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721352;
	b=kDd3/qzKKPMZ+Fgl991/CvSWEurBqoefCjtYke0feUFSooLklh+ZVjFFJTiZV8l3iJDe
	 Otdyk5nO+VpPrs2dq2rkqCSB+vpciKEBsHhfSaw+hjiCqSARoP0wYJFpgxrCsEU4PAYpF
	 XXrVxIszom3kfjNC51cGFIPWWXrKH7wOEFaey/wJ88/nh7plnKSHBm/h+Go/eTjyqSfJo
	 JMvzhvwezX3R7kVDXcPJZcU3ePB/S4EMYI7R+AaKDEZBfpor3R0JVHk4wCW52KBM0ub/g
	 eF1cc80N05F+GYttWHhw1rwoiBsD+3g/yFDNC45eOXfnE8wMC36M/FMziAOiq6eWOrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K1GTf89SoXJI176CMLaf9poxypeHVHadnp6xR4dK/1s=;
	b=aaT3yVy4lwFNFPwlr/o+9aRlUGuW+ymdDgYpvvBWiFQRGyBn/oKjSbmz94EuRP3SIYdB
	 xA/If0/0ukQFRwtFVKKKsyg7ohrTz4XQPnMi5y0O+wZGkXtJMzf5KlexY5bcyEBa53fKn
	 MSz+rdIess5uT2zQpPEmAZOVNtEvSQQPtjPTTt1zzlvuDK49l4lOqLh7/IcUiQyZCXJZt
	 4l45pEkM7bAWiisRtUvjglO/bFB1c+rptAadQyBQz3KDEJ4mtDC/4E4aWqPsK/dpdc5Dz
	 uOVm0sWrgAhqYn8EbH4ZwCAsaygLRszZMiYiE5pRPSnlDxAwpLBcN0ZGRMQI0/1txMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pVdr7TWb;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 842CD606A335
	for <linux-hwmon@vger.kernel.org>; Tue,  8 Dec 2026 09:15:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 842CD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pVdr7TWb
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-385c497bf94so4375521eec.1
        for <linux-hwmon@vger.kernel.org>; Tue, 08 Dec 2026 01:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796721352; x=1797326152; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K1GTf89SoXJI176CMLaf9poxypeHVHadnp6xR4dK/1s=;
        b=pVdr7TWbtWXQqI2/muoe/hC1NmBDrtcX6N3w8WbkoVuGEHhXXHAfODuMnr7LS+c4kg
         rI02arrb9u8BOVmMMiehcfRoVPqrQgCfp3BzQmXsxV2NWEckaehemdexgf7eXTOUgFak
         6M0eh4RGmqFsK7dS3y0RkaQZndCmT+zUQaJSMl93yyNXH5kuGtS/tSFDxD85dxPUJr14
         CG7CBBWB/G/8LRoSyOqB2EKsKk0d7kYtxZonRfdLbnAQW2zxmj2HNCSn7MxsD7/y/NP4
         iXQcmtYYYTnqmlA976vEpjuL4cSUENbmMfnVkw4soEVuRFyTY67IkOsBinSIN23XlXlX
         xA4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721352; x=1797326152;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K1GTf89SoXJI176CMLaf9poxypeHVHadnp6xR4dK/1s=;
        b=oUoCJxWJ1wQ53VHDHi8+vFhiqWC2wQqP4afdusuIKanhWBQlapvttiG4g8GMbz5NsQ
         /7TxDfqUnRFUPj5lgKhUmVe+JC/5W9F0ga8yKxPCD5g7mhnNM5pIUYsJX3eWjv+2fdvc
         Qq5FnsKUleUt3pSYm3S/my8t0A7dE09uLkyiaRNmLRdyyCtCNQRU3Hd1pAsnSYQ+eJS3
         TJNBtbWsVUnhjr8sdUsnUU5WKsXZYJUrin6R/2TvFcER3MI7hbTjxjhgUFM9eaUye8Ix
         Gg3i1KBgsl1wbwy03RRkmuOLlsX0PS7Nu8F8Q18uznxniBvT9iHeTKWiB4RU22nOmlB0
         /hXA==
X-Forwarded-Encrypted: i=1; AL+hErG9DYrdXSsIdEm9g13YZ+pz8GXDxUX21UQwIyqdFuMFgGGOATTVsq9NWCXSb4vBI9Gy7nf9di2DXdbAKA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHUjM1CTcZnYcHrSD0tssOLS4iOsb3RWgx1Nedxk5FG9SweC6bY
	5latmT1UppA++9ruF/LIv/QhRPxzeny0jpgsq2FYsn1dsyDoul7aQRM=
X-Gm-Gg: AZFdTZex2zoInyJk1aPCjmEaSv6LKNfJehC43m5YJtL91AZWEecfq7u/3CjW7pcDLKx
	Hir4ZoEwF8BhkvwoWGbe+qWK/4y4V3sRc81cPfMreGj2/YCNc0EJwTcNiMnfhZlmHDf/Ztk7sp4
	RZIj7nMiN0sjTiOisQy8zP6BFlgl3pLK1PyCr8x+8GZ+9TMUKrour21yp2hb9gl6YO38pDIIKtE
	lxkEkBFoU0mA1OmBiF/SqgC+tWwhefF/3bntyg7OZPNPDkQdnLuNwtWuLLLKwYB4l5f8lm+CWmx
	J1RgAj+29r4e3RizGDibuenio9hT2ZStfLDEBxGqncnYBui4Ssop1Rk5y0T60bRFXt+ljUOEK8V
	h8wpjjonerszfn71Gq2lSM5G4iDkNtJHO/KGteSNvkXkqnlX9HUxwrVrQJ1jFvDGUr+gsIYOzQ4
	DscHHMWvmsDVBNkNVxshqpmUjNKWPHk0je6gCy4Y0K8nhqwXurwWwqvIx4f90WT93WRptTtYjDj
	LXuqALvZ16ggPTVRn0DMKODt0Z9suM7sWb/1gT0gn/oBqUkbWcHmy4XVhrEUl3aJUZEgbT10R7N
	LzBLkZiYEsoTiH93FuIDsg1RYTgAT2/sEy46N3UjXoxxVO3SKh54wkQSK81uVcz8T166vfhCJpp
	+gxqO1lE6iwg=
X-Received: by 2002:a05:7300:430b:b0:384:988d:6ec2 with SMTP id 5a478bee46e88-387521f68dfmr21539392eec.33.1796721351362;
        Tue, 08 Dec 2026 01:15:51 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([106.221.69.127])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm54172712eec.28.2026.12.08.01.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:15:50 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: jic23@kernel.org
Cc: andy@kernel.org,
	antoniu.miclaus@analog.com,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	j@jannau.net,
	lenb@kernel.org,
	linusw@kernel.org,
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
Date: Tue,  8 Dec 2026 04:15:38 -0500
Message-ID: <20261208091538.5389-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206230741.12ba0f93@jic23-hlaptop>
References: <20261206230741.12ba0f93@jic23-hlaptop>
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

> Orientation is a less obvious fit.
       case SMC_INT_SMS_ORIENTATION:
               code = IIO_MOD_EVENT_CODE(IIO_ACCEL, 0, IIO_MOD_X_OR_Y_OR_Z,
                                         IIO_EV_TYPE_CHANGE, IIO_EV_DIR_NONE);
               break;

> Normally that's just a course threshold on a specific accelerometer axis and
> so has a clean mapping.  Might as simple as whatever axis is normally down when
> laptop is on the desk has a reduction in magnitude to the point that some other
> axis must be 'more down'.
> 
> Do we have any info on what triggers it in this case?  A bit of experimentation
> on moving the laptop through various orientation changes might allow it
> to be figured out and perhaps we can map it to something simpler!
> 
> A directionless change event on 'something' is rather non obvious.
> 
> There are a few events that are really non obvious mappings due to complex
> maths (double tap for example) for those we have no way to describe them
> generically.
> 
> Here if we were to have an ORIENTATION event, it could mean radically different
> things on different devices, hence we need a more precise definition if possible.
> 
> Jonathan

I did not get any orientation interrupt at all, i am just as clueless as you are.
It might be that the interrupt is only available on even older macs, But I can't really
confirm, As I have no way to know.
On macOS Any SMS interrupt just notifies the AHCI driver and prints the interrupt's name as debug info

I have tried:
	- Setting the mac upside down
	- Setting the mac sideways
	- Dropping it (Created a lot of DROP interrupts and a SHOCK interrupt)

If you have any other idea's i can test that aswell.
