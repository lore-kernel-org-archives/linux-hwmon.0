Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798812464;
	b=YgRumc4K++M8Nq37F51i0A2YScZ5kAEiNowMwD2YtGqwg9LYt5r3YAq5WmXA6kzb7VK8
	 7wlxwN2crYK53c6KqZIVQLWD23EjZAW868HxFhGP/uJRx4lwGkhXLxgHpoa1Jl/muVj/y
	 ZQ7JkH7o/6/abUen77sm0/ff7BA4XWyPaDkfNUh0YBcZMTV/TRL7ywv+o4HJiOg8w4ONu
	 LYmD3agu8lLVTJeSeg3TmTRk0jc2C9a2lFVWlej9NvYCP/IencR0kemLG+APVT/EoqZS/
	 JuW2Luh/JlDoK7JLSYnX4Wwzt7Glf1S65gDsJPQ0zkrm95qszESNRUzYJlPPlfScDgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812464;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=suebiIHTxDXsfHGk2TpdJEco/gxNPAFjKHnZyvdOVCw=;
	b=MrvPIC/vlELaeE4HKDv72wPTHXa1cYyktlVzYBDyaY16rvHGGTp8WYBUX6lZ7D2zO5tX
	 E7ITjxLAmoOFmWoDOGurO2jiz5M1TMlfEZkxuP4lVs8q10KOIilWxIfDNtDHQ7JlaWRQ8
	 mLNR5gqoc6Ytfvlq3YlMUkzpTv4uBWsqvUFj3IH8qu3wB4i3HH5T/R4FBL5EgrhmhRSSI
	 jH3he5MulK6Ff2QXunYQDc7IrO7r4E7xO52C8y37vy6lM5KYXus6bDhIohGX7ikv6v9JB
	 5zJIjV93La+8zyuaFjEuo2LJi+3Vfk3eamDe2mo244WLj0+SuTuLxW4R0E04RU9Sr5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LvObG1aV;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD439606A686
	for <linux-hwmon@vger.kernel.org>; Fri,  1 Jan 2027 14:07:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD439606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LvObG1aV
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3bedac03f13so23770a91.2
        for <linux-hwmon@vger.kernel.org>; Fri, 01 Jan 2027 06:07:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798812463; x=1799417263; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=suebiIHTxDXsfHGk2TpdJEco/gxNPAFjKHnZyvdOVCw=;
        b=LvObG1aV30pPUMDNOjiWEMK5r4jVpJhn2OH6w3mY9Zni5mXypzBhCk1znU0n9nCEvd
         975o3O6R/DbuGvvh33FsqoaXpCVFTq39fDgG6jtd+4d5wgr83CabSgdWiDmGXKDpjgw5
         y7xSjqjRUKDUbQx6UDp3OikyyWJXxQAmHq49xAaEs3xhmfsHz40+FKIWa1UcJdqEZpc1
         Xghp7J6EjGjd0Vyb2RuMHlXLJs8EtK4jU1Bd7fI29wJUKH7soyaMfE7HWWW8LsbfS3Hk
         HQCEhHUxPnrcwCipfaapmLcuutNWCIzNB3pMLmgmK4xhrTRrTwoQJtVCNK297HDM0p8L
         5jCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798812463; x=1799417263;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=suebiIHTxDXsfHGk2TpdJEco/gxNPAFjKHnZyvdOVCw=;
        b=TQaq6bgVMrlsrXTeBspL4z63WzmXPzW5DdQHOGpFxM/vSXkHk8mFqZIFAUR/CAO71e
         TmzsfDEBWDbWzwyaqwVbeVN5DPyKWUtAl/2jtbTU80t3ONyb7MWINBPq3KT+7YmzNtng
         kaBHW66YCCIhlhq2x6u2u2ujHIDSn2PNUf893ot37RZynberE2naqcxFQuyHI+PxCZZU
         ghc7FJt0/yyEHQnDBkIdFiwpkayRtZbrdSRIRn3poUMF0cD58NNl17rT3+tf9/GSOEm1
         XahgygsuDOGFAO2oFKaFA+bupCLBxqVYV40gDzCmUeQ2MsspKtvzKSWx/THGuJCJPh4p
         LekQ==
X-Forwarded-Encrypted: i=1; AL+hErH4WnYNm5sDMeocOgHLo61IcsC4ZG3F6YttxCovV89V2+BwKQEeAvFYjG7eILrIYYA1/1jFwznpvpS4eg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH07KmqH9kdxrxEI945K8QJ4S1t/i6O8SN5bQaCtmIXTKcXURcQ
	tUJgAGqTjLELGDDvlYZHojR5J/QH4iDUTZfEHyOyf/0Je+Ky+nAWzP7H
X-Gm-Gg: AZFdTZcyFZnGLo9bhiSIKT/Hj3zNNIS3Z0GLvbdN7mkFehKIU+y50MjDo1UYlX7ijoc
	k+M38GnP2EGHJ8HBqxdTv/wGuR3inLiENF4jBJQ0GVrR5tTzQ+2twT1RfX7SnDHw7/+5gdC6lWb
	1nHOfAdsdxlC+Ju7NiuLUMCcGYHavkBzzaWXFJ+HApbNN3cUPNiIEn7ny9Xhbj8/lg7JpWc4LhO
	Ilc0GDiB+4DmLHtROPRPExWQT6dm51z97SeNwp1Gq1ieNWPsS1mQuE2WRAwUkctsWqkkfjybdl3
	B1bs7mEBVsRzZbVlH7bj96VMjqRQdDKaetiSXJNVQR2xA67AlKfmNVHTIGinW9H+FI8cB42hxKf
	cNPsWvfno69dIqTQFh1JUnVukaHbfRwjyeY69gG/4iwDl3RulKwWrpykw0+7WsQGsYw/6OH8Cvs
	uuDz5aIhUAPCtZpu8dfV4R33TAwzYeVpN5TJwxLD1NlW36EB7o68CYeGikTF4E84O4l5G8UfpSN
	YUUoyYjvmrO+zMnb1V1Vif/NUqzgJ3RGpGkkiSPtjBr0j3OfV6qr+2uzYlDZjlP63skSJjeQ23w
	Moz4P/pwvJzUvhx7wbdmp79zXwGXz9yPBm8WZyIgKgklqe1kKaFr5LEpROSVwXU88WrFzOaNHDL
	/N7ylh1GGaWnHV6hV
X-Received: by 2002:a17:90b:17ca:b0:3bc:adaf:99e3 with SMTP id 98e67ed59e1d1-3bcadafa278mr8908354a91.60.1798812463005;
        Fri, 01 Jan 2027 06:07:43 -0800 (PST)
Received: from localhost ([2401:4900:1c70:74bf:43cd:5a20:384d:3b08])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm45015481a91.9.2027.01.01.06.07.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:07:42 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: Derek John Clark <derekjohn.clark@gmail.com>
Cc: Rong Zhang <i@rong.moe>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	Vladyslav Karpenko <karpenkovladyslav227@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	Jia Ston <ston.jia@outlook.com>,
	Aditya Dash <mradityadash@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	linux-hwmon@vger.kernel.org
Subject: Re: [RFC] platform/x86: lenovo-wmi: fan full-speed and WMAB fan curve support
Date: Fri,  1 Jan 2027 19:37:28 +0530
Message-ID: <20270101140728.500731-1-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <CAFqHKTmUAkzpexb9mbU75y8xEuMgLS+f6uo6wXkAfoxryyXcUQ@mail.gmail.com>
References: <CAFqHKTmUAkzpexb9mbU75y8xEuMgLS+f6uo6wXkAfoxryyXcUQ@mail.gmail.com>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi All,

Happy New Year!!

I did some holiday testing on my LOQ 15IRX10 (BIOS R3CN44WW) and some
research, and I have some more points to discuss, based on Derek's
comments.

On Thu, 2026-12-31 at 13:20 -0800, Derek John Clark wrote:
> It is unclear in the docs if the firmware will accept a new sensor
> ID, or if it only uses the sensor ID as some sort of
> validation/indexing for the EC memory location.

Neither one, the firmware just ignores the sensor ID. I checked the AML
of 45 dumps from my collection: 33 from Legion and LOQ laptops, 10 from
the Legion Go and 2 from the Legion Go S.

On all of them, Fan_Get_Table returns the same table, no matter which
fan ID or sensor ID you pass. Fan_Set_Table only uses the ten fan
levels, and on 12 dumps also the thermal mode. It ignores the IDs and
the temperatures, so they never get to the EC.

For example, SFAN (line 13183) and GFAN (line 13125) on the Legion Go
[1] and WMAB (line 49548) on the Legion Pro 7 16IRX8H [2] never use the
IDs.

Now coming to the tests on my LOQ: I read the fan table with 112
different pairs of fan ID and sensor ID, and it was always the same.
Then I wrote the same fan levels 16 times with different IDs and
temperatures, and the fan table in the EC didn't change. I also sent
20 C for all ten temperatures. The fans didn't speed up, so the EC on my
LOQ doesn't use the temperatures that I send.

> My concern is if some other piece of software has already set a
> non-standard sensor we will have no way to know about it [...]

On these dumps, that can't happen with these two methods. Other software
can set the fan levels with them, but it can't pick a sensor or set its
own temperatures.

> If it is the former I lean towards 3.

With option 3, I think writing to pwmX_auto_channels_temp would do
nothing in the firmware. It would only change which temperatures the
driver shows.

After my tests, I like option 2 more. pwmX_auto_pointY_temp would show
the temperatures of sensor 4. Fan 2 usually only has sensor 5, so if a
fan doesn't have sensor 4, the driver would show the first sensor it has
in Fan Table Data. Is that OK with everyone?

I also found two more things on my LOQ:

- A temperature is the end of its point, not the start. Points 3 and 4
  of sensor 4 are 64 and 71 C, and the fans only sped up after the CPU
  got hotter than that. The AML of the LOQ 15IRH8 [3] (line 138515) fits
  this, but the one of the LOQ 15AHP10 [4] doesn't seem to. So I won't
  put it in the documentation. Derek, do Lenovo's docs say anything
  about it?
- A fan can also follow a sensor that isn't listed for it. In Fan Table
  Data, fan 2 only has sensor 5. But when I heated up only the CPU, both
  fans sped up together, at the temperatures of sensor 4.

Derek, thanks for the sensor list! Btw, CPU power and GPU power (6 and
7) are swapped between your two lists, but no issue :) My dumps only use
1, 4 and 5 in Fan Table Data.

[1] https://github.com/hhd-dev/hwinfo/blob/master/devices/legion_go/acpi-N3CN39WW/decoded/dsdt.dsl
[2] https://github.com/linuxhw/ACPI/blob/master/Notebook/Lenovo/Legion/Legion%20Pro%207%2016IRX8H%2082WQ/AD748CA8B13D
[3] https://github.com/linuxhw/ACPI/blob/master/Notebook/Lenovo/LOQ/LOQ%2015IRH8%2082XV/2941E20C751F
[4] https://github.com/johnfanv2/LenovoLegionLinux/issues/650

Thanks,
Punnay ^.^
