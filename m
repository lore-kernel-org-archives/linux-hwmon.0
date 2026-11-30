Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043247;
	b=QMnu+g8oWxpp070Gw7v+tPRZeLJ4RuutwV5NzFweZfvYFwugTT8DFyIxeYwEHAiKuDNW
	 KxWeyrRLUMOTmqor1O22Q92fI4ZmmBLUbCU5mzFZpuVPNI6HmCSLTJUChTaxZHImhdDwz
	 N6EHES3ODJg7i8T2ttCzvTjuqMZu4wfLit5YhtfNl+3dLLwKRRuMPfoTwY8D/41WkbeHV
	 2PYS62IHW8orlpOtft8VtRtx3hycfoPCZNe2m3qADsD96EemK78X8oHaK+GCjKV7GR92f
	 k2NbMbOyo+/TpARdqCQzxX0vR86bDKqPEHKTBFdHfOBJ0Ife8/RPq0S2FWCeZECyw3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Ux7ZukA0HH5t1Ewfzhh5TuzuRpABiodbzpIwF+nFzZc=;
	b=mSnsm7h6d0TBwAiM+G+6sa5JwQiL5ujMHBiF3tYcAo/cfHDcm5eHHF/md0tGoVxKJSB8
	 PzMoWPz8VFKPDZF1/POFNc+Qt1YsRWB3+fluxLHntcWjwvopnZBPsQrUSHsKJs26erJz0
	 0ZhbZsAuzWBN5PIyZekhOkxLYd6p2VlvBWRBbCzS+zb1rc6JgzmvmYkSQpId+hyOGlo8D
	 Jo+r9iahjpLQNpeSCgHqQAflR1hXYLuFDMS/UW8K2WRERosdmx97A6sjg64GmKb7ZZYh0
	 NvmtbuPHlqMXEFMb0MDe//6hYcVZW7DeyOID4Ydg9+AdtXqlQHWHhQC37IIP4rDQuog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=thegoodpenguin.co.uk;
	spf=pass smtp.mailfrom=thegoodpenguin.co.uk;
	dkim=pass header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NQPuurXz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FBB2606A331
	for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 12:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FBB2606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=NQPuurXz
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-921318b2eb8so130308566d6.1
        for <linux-hwmon@vger.kernel.org>; Mon, 30 Nov 2026 04:54:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796043246; cv=none;
        d=google.com; s=arc-20260327;
        b=MgCdugapWeNiNQhHDc+RyuyqX5hdiuBSQxYhQcLHhPZD4G/j3pdDmncAmTQAYyIZrt
         eDlny1GLKRrMmFifdlSPOhKNIkbye85LX/hOMlHrqRHbX5LSrOs1e3tOa+F5ntHy8GCb
         5hAMy53duegvcTiJOpj2GJ9FiM5FjOGR6fIMYb+Tzp73l1e4gfKAbfr16rMR+8VisY8g
         xuK4FzkT2e+9u+yDIPGghjKH4TCWJolUETUveaLHBcu2OdfSbLFPYKPRrkojh95uNYa9
         4YMMi+3l1T0QbLMmunzWRIaCilohN7XiMafjGPTqDRNqPjhIqYHkcnNpCthm87MJnNSL
         EO7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Ux7ZukA0HH5t1Ewfzhh5TuzuRpABiodbzpIwF+nFzZc=;
        fh=zdgULysr5cBuVK28DEDIrZmPPhutRY5Q4KlvB/4OA8E=;
        b=U1Ole1qllIyKciOig59KIDcMYEPnEzg6pm5ea+PeYqqXdmu0bYgiDRiZlBzIfy3U0K
         MBd6VSMgGZGmc08tAAJPcJGuVdIQqGuKhR5maoB9e0NglsQMPBrJrVkSl+nkO3WpnHSV
         GyxuC4J6ggG8lXaB1oNsgjSThWwvnBN/QG4PasAYBpZnMLavrdxKeXExSiYcpo86XlmW
         TcsXB0XZ0sAbhfqZhShjt0g3PAgbup0d7IgY+wuZYbMJTjj8tz4+9HMZdJqtTSg/XBH/
         gBnKrZF/VWN+aiPEy8uaMT0A4Nz6m6UhEzTZd5GctWo+/KI5J6PbcMieap3XF/ewUiQX
         vFbw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796043246; x=1796648046; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ux7ZukA0HH5t1Ewfzhh5TuzuRpABiodbzpIwF+nFzZc=;
        b=NQPuurXz3mWTd+qGP6RrnUw3V8AdhyyGAYcq0SoLhSxeQBKBz6d7+ezETob9xYEtkL
         J9V03QfYzr6b6HAo7Q29/ZE1hy/Qkt+NbKQwJh/YBk+z4BpB9a03PvbOA1NF81sQzz1z
         7l4TAleIsZ1zHHIJfbHq0KCzGGNC3WYOWQgmd1+hj25960YoD46esMtz6YUBPZeQn6Fj
         yud18dZ7H47fFPaw08v5WI+rzcjlfSH/0b4rQQO2RO+N3mTBrsfAZjB5eMhwO6y0rCFa
         PmDemRhkrMxvvYlYlR5QYHIEks9tdhJX5On1oCy1mhnvyPgLD18iXEoZemBTr4RY9EGF
         uPiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043246; x=1796648046;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ux7ZukA0HH5t1Ewfzhh5TuzuRpABiodbzpIwF+nFzZc=;
        b=IWxolBb5/JLhNCqcc9WCk1HbXfXm6d0eoG4mGEiQnXlWmrpyVfc+5emXW0gHk04YGs
         E47J4sT04vqIA3fEQBVgYf1tUlFJATb9CA0nmOmiAsKBadnskqtYphnredrCqnOOMGef
         61AAP5KhDWWjJZ127viT+CO7KcT+HBe9NDVOu7UQVwClFrlSCPCkkeXK4AuX04rYI84m
         5WrAjgkbtn5ZjPlN+5ceihX/FMi57qzklnUja2WXADACQiPIBcIMA2K9mVFfn70MPS7T
         +tt11zBS5F+FjM1LcGt+L9E0qn44VYjg4VS+LYcq9js9i0seHZ1Kvxq06ZWJ9yCujxKb
         FJtg==
X-Forwarded-Encrypted: i=1; AL+hErFa0ou44S44Y2BdTyoyGwAbpxxzQtvrMOiu1e635joXqdzsTq4UNmqiLzCUjPF4JKgYY9aV8lAT645C+g==@vger.kernel.org
X-Gm-Message-State: APuU4Z/h86iJWGDklgvVy0+GBLIfgtLwxlCtAOJhi/8I8vIUsMckcXFA
	pj5NJKdpX7LpEIA3W9KYTH/iQL5jvzoU7hEMnp20a4pMBM2sau8uz4kcDgKUs/EcOVUBo5GNQyV
	tuxpeSCTH/GZ3+gj5qXl58lGOB7Y9ZEvoWGIJXeHY6w==
X-Gm-Gg: AZFdTZdulZjbfKDLbPrvuEqKhNfVz4DI0sSzn0mChi+qEclEJyqEGLUj/N57uVa46FZ
	LZxyEZaZSXhy8O9TV4Pmmg7Dyl/MSiMiYhIXcEgkAR1zIgzehl1hzivx4lk5Ki6XVSAtMrtpESx
	o1OQp5t9fUuJKci4T2HNaK4fl8Cz8xRZnIteVUKordt2h4y0mc276x0SeGG6Vm44LiXWlBk1EGg
	mnt7k/Epb3cG1Xx50+Dn19ceLRZbgltUl/44nOVE+0mRYdomjqnoGMrsDASgLXUWtiehvHIFdhb
	S3O7rhDycUCnkuT+3e/7z6Wqoj/XDRJpfUMmZU+hqNV9G2TQUYEp1EGmNVxNrxWmyTRkCLWjmN9
	SZHsokJSQbzC3I9Zy7Xb6Ru24bant6OcLjqBwg1o9sWOrVkBgF//IuJcFzliGjW4aNtuV/1fAKH
	Rijh0mgrTdcCO3blA+Hf44s0nszOq7FZw=
X-Received: by 2002:a05:6214:529b:b0:921:6536:79cf with SMTP id
 6a1803df08f44-92165367aadmr390627056d6.5.1796043246072; Mon, 30 Nov 2026
 04:54:06 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795589119.git.u.kleine-koenig@baylibre.com>
 <CAA6zWZLp998F363tRSwJ1VuS6djfnGqPDDWjXC3o=JvYkCuOAQ@mail.gmail.com> <87ba5a17-5007-4d41-8cea-76328e789537@roeck-us.net>
In-Reply-To: <87ba5a17-5007-4d41-8cea-76328e789537@roeck-us.net>
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Mon, 30 Nov 2026 12:53:54 +0000
X-Gm-Features: Aa3M54qqzIm437Ta-hKoLXIHNxQtflOma7pcgafka0hawEijxChmaU1yDcfK9mg
Message-ID: <CAA6zWZ+U=PxsttDLjcz3Be8jnzV3MSXgQowUYxsbhvitUjuF0Q@mail.gmail.com>
Subject: Re: [PATCH v1 0/9] HID: Make driver_data in hid_device_id a union
To: Guenter Roeck <linux@roeck-us.net>
Cc: =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org, 
	Danilo Krummrich <dakr@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>, 
	Takashi Sakamoto <o-takashi@sakamocchi.jp>, Geert Uytterhoeven <geert@linux-m68k.org>, 
	Aleksa Savic <savicaleksa83@gmail.com>, linux-kernel@vger.kernel.org, 
	Ping Cheng <ping.cheng@wacom.com>, Jason Gerecke <jason.gerecke@wacom.com>, 
	linux-hwmon@vger.kernel.org, "Christian A. Ehrhardt" <lk@c--e.de>
Content-Type: text/plain; charset="UTF-8"

> On as side note, unless I am missing something, it seems to me that
> both series above might miss drivers/hid/hid-steelseries-arctis.c,
> though possibly I misunderstand the code.
I have looked at the dates, so the series were created before this
module existed in its own C file.
