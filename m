Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.191
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796960407;
	b=tPpXWWuefvoBX+ucJpI2wNDqsGYIrS2atrW/VRd9iv7TiOM/FEWzdm8L8bJbJCk0UpVC
	 dLN3XFtizqf0M4TCsYdpujlpDTgQF7PQBsTcdfrODNEBuObSPlM2BvT/2ruJaxxUeKjFG
	 4UgSUcHiFevBo+deUiLbIUelVmqGC+z5qF9+8tNJXacPydgQuHXY/Dj0+2e8p8DEouXXh
	 KdtnIEBC6m2MJw6/JcFHsCZR7ZDC1hRLVeWGOsOtPs/kWgmQ9ijRKhgSurnXCzMCnZsLc
	 cU1twK9ETy/fVcfc/saQAk+X49Gugb9D1WAj5eERaFa9lRonuixQ26B2KjeYI1Asadw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796960407;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 In-Reply-To:References:MIME-Version:X-Mailer:Content-Type:
	 Content-Transfer-Encoding;
	bh=lcFD5K6oCfPHwrO2lVOaq57TJVFmRE0TCtG1Fd5HQCY=;
	b=IUxY1jq1vvEuexisfKRtcolurlS3uA1hWFCxIvvZDn036IU5epwDoQdwzsmoMUcXn/Bh
	 WStzhpJHnU2mvoinJtpW5SpqHXBQCMOIXC2FjL8+BE6RuvCoZwnqT+r31qrt8LAk9mMuE
	 zCtA0qgkMviBNV0L6ubsNPHHBGNgd7myZq8R/pxWARQCYsl9Us2fqoTY1EiLCwmBZrSpD
	 gpqXJWeAjpvtDvbxd6HM8VujZHQUTLnMvsFgzQMHtyykd/peHcTtiGULse6jNKAM5wFzt
	 lIQw5UcTdYyEsG11gX45R+JY8PjElxLk+hz24ev3YRpXc7mQMNG8/DAnT667V+D+RtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=xs8M0JVw;
	arc=none smtp.remote-ip=203.205.221.191
Received: from out203-205-221-191.mail.qq.com (out203-205-221-191.mail.qq.com [203.205.221.191])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA542606A31A;
	Fri, 11 Dec 2026 03:40:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA542606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=xs8M0JVw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796960398; bh=lcFD5K6oCfPHwrO2lVOaq57TJVFmRE0TCtG1Fd5HQCY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xs8M0JVwzfEW5kxvcWzlVa2hPyFoGbRKwfbZ2gNPIHDdKrdN4B24jxwBNdNivhQMP
	 ooNK7HG1qdj1u9lY/uvKR0Xuug5Ql9hdvuJ6ZFVEdhuLOekvXownTHeNkYysCjAy/h
	 PbdliY/5nEtBPUoLwvosUjxyKcDWj91gWFhjzruo=
Received: from archlinux.localdomain ([220.189.230.34])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 9F83FAF8; Fri, 11 Dec 2026 11:39:56 +0800
X-QQ-mid: xmsmtpt1796960396tde5ucbzd
Message-ID: <tencent_929202C02E8E136A4F9E09F7BF6185FF5208@qq.com>
X-QQ-XMAILINFO: NdB5/PuY7PjGAajJacSI28xkwM2YUvhKpJA5DGaEtAMpP4+g5KpL5eGUG+Yi4t
	 VrHbZuZUZucQsHsGn5BJqGVZ6PtljKuXZQmb7kBVPEbbB7QRyqqj4ANlrUWqv4iD8YgDFemGb4BQ
	 dsHwc1dS1fuMpxr2K7My7fW4xaxUcYIqLfeOf2N7z5hVqYW1TaJSzCSHMfCEIGp+aCwBiYoZe66l
	 6em/G7dFLpiEUk8Hj4hMFBGkawKyf/CanasGCkT2XgWTmXJWXwfF5AcmAnEsUIEwW2BIYhTnya/s
	 diHWLjPKmO6dOfdFwBGCz6wqrVw3T7r1zQtC5cTfnNHufnxQUguUy6yX1HkHhY5My9tDyP8V/tnZ
	 8NcaYuiCyNsh1S6laT5+3pAHIfH8++0dyyhHlOaAqj3oAq0OPoJ1z/2pYBmxd/EVSkesKil94bWR
	 LL0LolNSLkeFPBWAQ8JIfQBgZE8aNuh2AQcYe2JGnDfUBl9ItTZ1AZAouft8lGM5cnT+xV8LHAgG
	 FJiSeH/aBL73JRzNXn8LDRK9q/fWcl40ftIWvEq9bDZeIWw7jLSQqlg7S6ogiKOyZ/QQUWU30g7+
	 ZrsAx4W0yX9FmE1mb7bC3NDWROTRt4WsqF7fnkC3LFPOjlQ/t2bwY8222PvzY3SCWU0Iiw+vAMSA
	 a01zYuGsdHIDAqtwOb2v46O/4DD6/R8dATBy8EFheF7IDXSwDSXqQm1XSHgBk3iBbvEPaxeOtd9T
	 9e8WE0xmykDC9IBm18hJw7gNsN2w19WA90/q1D3bViuXPl5WhWkiZhFKbvXaDIG8FET1/nL65Lbj
	 RaLew0vtEXNXBT+fdOBzElHD99Wh1uhUxUFupBMfHdMdbqpvVGAc5AfKKRcee+X5cdyNY5DBJuBw
	 oiGXhmd34WZNRy9cRkpk2SYxDrMWcvPhi1Bi0RfZrCel/8AAXaafQXHTe+01yFA3G/1LEyJtD35C
	 I4KQcV3ivFNPPkCZaDZYyBzjGv6Dmu5OibBHy5BD6asy3o57kPrfkbS1uKWsq8tACI+o+zGgTgz4
	 qHeOpfFyhYTc3oBLQB1hzFcNz14hjMds+6agRJmDUM29lqnyFJ
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
From: Miao Tianzhong <3514767322@qq.com>
To: Maxwell Doose <maxwell@maxwelld.cc>
Cc: Guenter Roeck <linux@roeck-us.net>, linux-hwmon@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Miao Tianzhong <3514767322@qq.com>
Subject:
 Re: [PATCH 1/2] hwmon: (pcf8591) convert to hwmon_device_register_with_info()
Date: Fri, 11 Dec 2026 11:40:45 +0800
X-OQ-MSGID: <179696044562.232.16903282927769194294@qq.com>
In-Reply-To: <DNHJR9WACMLN.3M4CPHTUNQF8L@maxwelld.cc>
References: <20261210-hwmon-pcf8591-v1-v1-1-c68a0f3b769b@qq.com>
 <947c659e-f88a-49ba-8d65-cfab70f16378@roeck-us.net>
 <DNHJR9WACMLN.3M4CPHTUNQF8L@maxwelld.cc>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: send_reply.py
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

Hi Max,

thanks for offering to do the IIO rewrite. I started one before seeing
your message: it works locally, with the four inputs exposed as voltage
channels, the DAC as an output voltage channel, and the input mode
selected by a nxp,input-mode DT property. I tested it on an Orange Pi
Zero 2.

Would you be OK with reviewing the series when I send it? Or, if you
would rather take it over, I can send you the binding and the driver as
a starting point.

Two things worth knowing for this chip: it has no ID or version
register, so probe can only check that the control byte write is
acknowledged, and in the mixed mode (AIP = 10) the differential input is
channel 2, not channel 3 as the old hwmon documentation says.

Thanks,
Miao Tianzhong

