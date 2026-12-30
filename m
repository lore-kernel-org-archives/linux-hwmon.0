Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798623665;
	b=xXIL8H+067eDg4Bp6iSIalVgrAx+CNNQ5fbqtU7vnbV1lDIsWyJPQ48ePcCVLev6sAaP
	 3NqWDY2CrOFlPqbSzLA1uqJIORcuo3iAdiV/XiO9HkFWX/WGvgLpBBaU4aFgTjy7sDEiQ
	 45cMLRCv8wgGOWome/N54XFHWj7mdLphxSUbf8PblSpimSFIe1JDkQnbfjL38vPiQQdJz
	 3OpVE57tNvXCGyN7UDRwBn34f5SSGIMfod0ZcpsbQvo2IiGoJq1PECei7pkQDd53HEqsd
	 +Rt+BxRFoet9/PwRPXIZI8UpVuSzq10KD6uk8rDvcplD8WwPk4w0GETlFhnKKeOz5Vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798623665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=MxSIllTRXHjiAv7UFGBNxSb8qh0JxkvsrJaR312VRf8=;
	b=iM/KrOwwj7GYXycSuTswy/xoYfnw0AhixoAUkhBWeCVVAJ5CmjqXivieouWKEnoR1zpQ
	 rgeDqaEgTPe/LgjU9AoDncU9TT5bJznnNJ6tCt4tiLe5EVCXHy84ablrG6WrfUHqDHrWR
	 o7NaiigKcUCna6QyZrSYn2xVS0s91MhWeErxTXs88q1QCbP1jgDYI5RlLllkLQ+S4rZmK
	 b1fBbieBs8q6ifqcP5diiuZ1uSCubKeIpcXD+RDAhCC34ExNgitKLTTDHLo2WgjpJ3/JO
	 Z4S6IAEjxxW6M9uuo5cpPDGX7ExlRFMpuLl5IFl83ooIit2ynOnU5F05G6iqiXFN0/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SbiQRM2m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10CF5606A31F
	for <linux-hwmon@vger.kernel.org>; Wed, 30 Dec 2026 09:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10CF5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SbiQRM2m
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6d9f4089debso5406534a12.3
        for <linux-hwmon@vger.kernel.org>; Wed, 30 Dec 2026 01:41:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798623663; cv=none;
        d=google.com; s=arc-20260327;
        b=VAkWib1vEYcE77ovSdqyDYI6wSUXySQXd1/AwOOjp8tF5PS7/101cZtHcgLZ8+e7jd
         T1ZPlbWfHP16uLvKPs3e8h0kKXdgiD2Zo1ZD6sn9ZtCmVfVByOo6UnpKD35BiHHwhjq9
         1V9LGml6ZcXlYXcdf5QwojdNpL1WnEXDh60p8dD0mPn+d+gQnbjzdnY8Q9v8SxhkYzWZ
         NB3OS9MW1s0WBtKRkeEb9cnJ2xwYCCeyvDNo3jYe+5tlF6Y98Qk8XFe3vqYgioGBa9Vh
         OtX5c4Ss6xl+vycpF09j0qs1dneNZegcNo9BC+Ay6C2vvusKGsrsdadWOlwPOZ26hnay
         YDow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=MxSIllTRXHjiAv7UFGBNxSb8qh0JxkvsrJaR312VRf8=;
        fh=AA7PfW45k+UvBUwe/mxO65AmAC1/zIGs1OxxYhlBNPY=;
        b=E53p0TiZgf4nWu9TXp7He04q1omHz3zAKw3yWLRqur6pgvUrG80nDLKDhyRmPnWWAj
         xoq81faMMTluB8seNA6LNsfbiuaKUeIn88qdT9+3pkGZ+4maSKg1RLBzc2MWTxlUU0+4
         U/QClJIEcC+RErHsFV/Vs+cZ/zJf5x7fjQcW16Vm4bcTFgbSeLhXF9XsefNdXMp9iAqL
         wwk2nHIHOc/Xtj9Sp24AzZxvXEoDV3h/Q5O041ojKTQlZ5HEVv92Jx7lxkEta+Z8FAJY
         10vbHmHevcWN3fuDamjBbjrajozU0ZBnbqqpsYEL2xOt1RmLdDL0JFwTvZWMVpsDamkh
         5sqw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798623663; x=1799228463; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MxSIllTRXHjiAv7UFGBNxSb8qh0JxkvsrJaR312VRf8=;
        b=SbiQRM2mpeU8a316iSlFC5I4+Y3r46C175As4gRzAJjHS6CvqATnRlJhF+x/a3vyTF
         oRhKOQrokJP4RjO4beke6LYpOLCx0STBvx077niDRlPjByEwlaYnFRVjtmDsYnewHNCH
         4dgitCw3Nlkz3MLzJifR9MPF3TN1tm6/bn+V/1rXxzjwlrODv19aiNj5gSwVUo5xbND0
         oVeaNct5jJfC9to4PBNCFRgCa6EiqsIsXFVGK1P4jMq8REtPl6FTpib++DRdV0NkKuM+
         HqkQR4M/F0SqHheNoAbepQbjwvOdrNN2v/UEhgi+npRFQj41IAyMwneIPz59glUhg+4o
         Luzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798623663; x=1799228463;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MxSIllTRXHjiAv7UFGBNxSb8qh0JxkvsrJaR312VRf8=;
        b=zMdwXCk9Yv/PLf/DduEqV47JTmdNIVeW7PofA3xR8aSBUu6XA9xUL5AGAjWUmX8arJ
         sfXrRGcaDg4+hua1Is5IH9W1W4k73//w34HCCX6m7cAIDe9+Fk973pYAsJnxOGtsu3QI
         LIwcDJD35CRzDFYFUW1QOhxOxl5RxfM/PAVzkCBBNpWqvV+q9SaMhQA+XLN1PkvpWSUd
         DkKbdhTjBm4Gjh4jjv5IeZY4KlndDsf+GZgVZ8Pp7dP5PtMyKA/vsfXZgo8x96/1YWQY
         74u0eXXVfPOSzFSzwIWr6h69LgK4wK7pKIGYSlkePrfTc/6FDMLI+j0wd3qaigOcTjN2
         S00Q==
X-Forwarded-Encrypted: i=1; AL+hErG3gu6AnZDKl9WAx7tZZalSFZQHV7DEfUq5X4yLXCXqBQyYeIuIRLtXGLN9hlYdQLyzIVs0oPRt5MApbQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG+LQ5y1UcAzUwSVLG0K6zUXQScLp/qcrQFGQfa1cEd0L0k64IJ
	jtEn4ntd5LCKM5h7ki9ZWfKdrm5hqreIvODEJTjBCqbYsIBis9BT7FOlFS8+gZDbAenJPxY5rWg
	RYbPe+PtFNsLk6fIhl7cKyIsdjGX3g7o=
X-Gm-Gg: AZFdTZcDPFJlb9Y6Vjw2mSzsDEY8to102b+JE5/GQ0OqrGcu9YM6njQZLQ4HCOv1Fcu
	kOJpzTfc/vSEdsojVdmzDdWV0bsmTbPLEnEAqKPfnQAKBjITEE50OrUvmAbpBF5agvwwZVXwY6V
	h2+J+tAh7KirtrJi81rw5Z2w0UF8uO2B3cfGzDc01Us/6cNSQZmTiYT2qN7dxxY9wwcdmyBBJKS
	/t6pLQy4H14vJjvFI4NCjadPXvLXEdq/I1KyweOl0VVUOqv1hKII1BaVgScygkTpmRBMMb79Kb9
	hbrMdcqWo7wrBtPEv0JuQizN0tm7zTfZm0dX9G29jAP42mZQLnkPFEB103xOhdHXoQaoIXntFQx
	CLr1dtJlhrBwES+41yM+Al4PvkQk2Q/K1bt6unkZZBLYrhpQgasjhwmbzL/ByPs0ak1JuaNvcpT
	kz5FK28hJEKFvLkNc=
X-Received: by 2002:a05:6402:2113:b0:6d6:38a0:9473 with SMTP id
 4fb4d7f45d1cf-6d638a097famr8245121a12.30.1798623663088; Wed, 30 Dec 2026
 01:41:03 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119-hwmon-da9091-v2-0-d6c624272a9e@gmail.com>
 <20261119-hwmon-da9091-v2-2-d6c624272a9e@gmail.com> <d31045cf-389e-42f3-b894-e2458e39ee64@broadcom.com>
In-Reply-To: <d31045cf-389e-42f3-b894-e2458e39ee64@broadcom.com>
From: Sander Speetjens <sander.speetjens@gmail.com>
Date: Wed, 30 Dec 2026 10:40:56 +0100
X-Gm-Features: Aa3M54q3itKnGPd7Tz2S900m-wWTCDziufI0L-J94eJCnOdUgh56VE_rOxXuTis
Message-ID: <CAAOJLPHcitw_O_-kMBnuCa9NF2H14qWMgfhj94cstrmot+TctA@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] firmware: raspberrypi: Register PMIC hwmon driver
 on Pi 5
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Guenter Roeck <linux@roeck-us.net>, Ray Jui <rjui@broadcom.com>, 
	Scott Branden <sbranden@broadcom.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-kernel@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org, 
	linux-doc@vger.kernel.org, Peter Robinson <pbrobinson@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Hi Florian

V7 is already merged in 7.5-rc1:
https://lore.kernel.org/all/20261201-hwmon-da9091-v7-0-cfe7a426f645@gmail.com/

--
Sander
