Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720130;
	b=IW3EzxtmVLKtUnXJK49NKRqJTb9AfLEHXvdo1xKbl4mEVigJwVy+JU3kPHPDp6uvtAw9
	 tGTFHkoeUTqYbSgK02MpaGhRGcUhXp8A/kkmKd56sZxzAD/hs35kI0/YMjvvSL5MonLSL
	 YkJRYDzYTmUnqDNKAI+xTUSvlKsFPJwk1aW8YIdgNeVaAg4G9YhJ+tW5uC1YTKy+FLnFu
	 6pUjOMc9RBPSPMZ2PI8QsgY+QO9BnckCvB+ul6Kz3Koi8WR7jc8plAEpQjRnsCFCObc49
	 aC1B79kEMEaoKnq6kvu0NUHpFvJqOllbXdDpc2DLuA4BwcUhUjyOEej2/biGRvmoK8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
	b=eNWJEwiDMBzTSv+2Vm5yRjU1WugBGqZFubF/6Mq4saWDAZ+3Yi9v5wqH4l3K+LIef90h
	 kOmgNtDF8pqqrA1y27H8NrCD2EM4IdY9iyvDLqBJsgDdYKro+krA2rnbdxdQdDPje3j9u
	 yKH73TuQFJT1hcwNe/g6VsuHTft7clKABJ/o8DGBhE5GvcyokUqGvLbviAEUrfYB73my/
	 Q8+CLnMWgJXTzTrNLiNfgy3EUBfPaIKcK+0BSSppZ4lbHvnQn5zxlPMpC+crdYl1Bc2WN
	 OAEIDw1SPHsELluaD7LkyUa/2wieZUK0yDMtKE+oBY/GEPeaAD8rdobP3vMGl07ZPCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mi7mSfGI;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A76C606A330
	for <linux-hwmon@vger.kernel.org>; Tue,  8 Dec 2026 08:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A76C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mi7mSfGI
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387486ad5abso7682470eec.0
        for <linux-hwmon@vger.kernel.org>; Tue, 08 Dec 2026 00:55:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796720130; x=1797324930; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
        b=Mi7mSfGILVv07ka/pE2gsH+gezWSmNlFnM7HRcWmfQ6+jOsXZjzWJDnfMNs32Vu5eC
         ik+KoE8Ed0Llm0lVDlcc4dvVC5YVHaBAHw/QtLJSofEqm5eUPC5QO2kSPG0v3dF0FeUO
         xxgZv582Qk2ejy+y4ZH7S1XMWndiPeX0q+Iv5zlxEWdFuPwoPeVW+VPaLkxn28Q3ejTw
         xlTWnabonFdYEFkJCdCHTkFR8l+lE2Tk2XuLEU8goySAIE6cTZB+HGxo9QoxjtHWUGGA
         TkEdtdWi+qsNmPVKy558fPiv/VkKSkm7uYv2JiKd6MshcNjVUr6HYawZ7Ak2plJKjdFn
         w48g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796720130; x=1797324930;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IWpH01BZhGlrU3ml7GHirrIKb8W5vtuuTYZo5K4e5Vo=;
        b=FSxNCX8YmV3zgFImaDZdwGeTN7cdr3u+8Cx8F3ZA7e9vmEMWHu+ZzvJo4u1nGp9u71
         lQ1EfHYqmwk6RZ9ARC7TNU2jduonEFlQ4+09++YxlrhSIOxZX8LfPQi0ON6cVgFMNEq0
         6qlC9Wu2/PhUOum62pCiUfaqfVNwf/qGHA941WwA2WvQd8VpSMprBce1RNBIO1pqYJ3Y
         ZGA/aCPilMaPHDNhWpoceOucciZewMXba9IwbaSIK+rXm3XJYVR7D6VXgATdhg549nm/
         Kul3rp/8LxM+7YeSUd640Wbu0N2hPrI2U7xjGoyKwXiewMo0pgLi/UDxvKrLvV33ovas
         hWzA==
X-Forwarded-Encrypted: i=1; AL+hErGbyrS90Jqk+c0KY5V5bU2fjgWceTR8Au/wr0R6GSJL7oDl/7w7QnYZlvKjocuJblbh6XVgXGsx96FrPw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEkGhvj7fRMY6Dr8FaGYIJ+7rZc07dwuO/TJQxK7VxNe/RsaGPW
	AxAm88C17YKkrus6tc/PHu8qj3THSu5CGsovN23B86LgGJYL/6Va+Fs=
X-Gm-Gg: AZFdTZcw0kS6lrtf3DcZHnf3zIz3oCxxbiS0rqu7sW14d8kI5JVeNeuBtH2ghSC/x1K
	gpenHAuUGXDgoyGeIaWKU/tEUx9P3qbP3t4etUQhAdCps5E/pH/XdSUvUyuV+G16Gb4fwMh5Hs/
	95IbdDhOBMhfzMAqoEa2HnEWHeA87Ju/XHnTV+I5NGrZcbVSOXAMF9YA48A9ttX2FAvjr38u1mp
	I3xKuPpC2mFElasxVmMyxkGDG3aCbv0ActfuqAY+idAbVW+o+SAkIZijqOVN1Z9LEFULKmzXO6o
	vBYKXjehqAgpvti8w9pr79qaqK9pfOTX0Le7PiQ3WSMrYaMPN9keFyPI2SLQiRlMkrHDWiu97Gt
	aIv7hgli2HiSFFeiEJaotTseMIKtlKQ8RcpUhYkQZdJJJbwgPmszK79Xg+aBi2wga5Ep+qMKhai
	NcwOhTCzxssTEkileM34bkUJv5H7PrlcAttBlBRIEZcP6fuW/XujxygF6NYSBKIVjPUDg/bWwez
	8Byshm1h9C4mgsWmP+ClpB3OymDP+XvfVKF9myrsH4lYaZR6eVaor6OEbQ/1UXnGtNYN8KiGLgT
	OslA6gGK0Mp7dBcxNJnFz7aX0V/zXrBRMj8ue5PQY7wimV85H87QNgU5jUsz1xsjVQ==
X-Received: by 2002:a05:7300:6d2c:b0:386:aff0:6109 with SMTP id 5a478bee46e88-38751fe24b0mr18970076eec.2.1796720129270;
        Tue, 08 Dec 2026 00:55:29 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([106.221.69.127])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm56475527eec.19.2026.12.08.00.55.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:55:28 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: jic23@kernel.org
Cc: alexandre.belloni@bootlin.com,
	andy@kernel.org,
	asahi@lists.linux.dev,
	atharvatiwarilinuxdev@gmail.com,
	bhelgaas@google.com,
	bp@alien8.de,
	brgl@kernel.org,
	dave.hansen@linux.intel.com,
	dlechner@baylibre.com,
	dmitry.kasatkin@gmail.com,
	eric.snowberg@oracle.com,
	griffin@kroah.com,
	hansg@kernel.org,
	hpa@zytor.com,
	ilpo.jarvinen@linux.intel.com,
	j@jannau.net,
	jarkko@kernel.org,
	jmorris@namei.org,
	keyrings@vger.kernel.org,
	lee@kernel.org,
	lenb@kernel.org,
	linusw@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-leds@vger.kernel.org,
	linux-pci@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-rtc@vger.kernel.org,
	linux-security-module@vger.kernel.org,
	linux-watchdog@vger.kernel.org,
	linux@roeck-us.net,
	mfd@lists.linux.dev,
	mingo@redhat.com,
	neal@gompa.dev,
	nuno.sa@analog.com,
	paul@paul-moore.com,
	pavel@kernel.org,
	platform-driver-x86@vger.kernel.org,
	pv4k@odayny.com,
	rafael@kernel.org,
	roberto.sassu@huawei.com,
	serge@hallyn.com,
	sidemantoine@gmail.com,
	sre@kernel.org,
	sven@kernel.org,
	tglx@kernel.org,
	wim@linux-watchdog.org,
	x86@kernel.org,
	zohar@linux.ibm.com
Subject: Re: [PATCH 04/14] iio/light: add new driver for macsmc
Date: Tue,  8 Dec 2026 03:55:06 -0500
Message-ID: <20261208085507.5348-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261206225510.5bda292a@jic23-hlaptop>
References: <20261206225510.5bda292a@jic23-hlaptop>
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

> This turns up quite a bit with devm_ actions added to unregister it again.
> Can we perhaps consider a standard devm_blocking_notifier_chain_register().
> I would be a little more complex as it would need to allocate storage for
> the two pointers needed to unregister but not too hard and there
> are a lot of devres examples that do this to copy.
> 
> If that's for some reason not acceptable outside this driver you could
> still have a local version.

I agree that this should be a devm_ action but IMO it should be a separate patch
outside of this patchset, as it does not really make sense for a generic change to
be in a driver addition.
