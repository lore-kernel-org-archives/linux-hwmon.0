Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797493502;
	b=asPe8kzHNTuHo3ZcszvrPX9LfmEQFuAU+BEzMGm5mFl+cIzC6ppX9P6rXHigvw8YLAz0
	 8xCcTi8uKooPWu3glRrqdZdTqVFyXa/xIF6q04mn2ywmca8UDH6z+Ehj87hrzaaX9iBR8
	 8hxjMEi1r5v+vrhQOFF6BuEAJhIJ+VSUEmrrxRa5OYcMdSvKuCHj+eIpgEkwWJKbqaA5P
	 gPcfsxb2+7z81i2QIEHEFEcoTvOV6bKXdpg8wjrjTKdD84SaqnW6R0gywnRhqurYBj+6a
	 gcD1aEbM6TsSnzfVkLxXR9gN5b4V/cBf5nN+WirRrHSKQCoKyIncnIjZerh45Pp6tQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797493502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0TNjMxNLCI0iy7Ntmnr/N2D/aclXk+Ws6nazOJv1ojU=;
	b=IqG7K2jjaeq4cKjmTXD0SXYaqG95eiaDmtpcB+jt5Gf9OyNAoLu3RBHYG2Q/n+TgXD5a
	 hXiJWx/3irXbo8aypkjEnxwPs3bAlMEvVlrrJiVRZUYmo56UxPXW+CpRis/o58ppX5HT9
	 ywUxuV5dLEr1L+Xu4O6PEoeM2fKDBmBgoZMMV5ooDQSq6l6pBv8/GmA4YGrEVvASM/sUX
	 UGpPszryqcC/qYpUvRDT2DvhHIOsIBC//SHxuZOujmUA/QqbHDCzY2oZowJlLOdbWk5V/
	 y/2okpq/aqQuIRxZwPlMNeYfevZUu3kKyxzfaUWCTDXs2DsKcRZQOYbzWabE28xlUog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qdpLMFHT;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE3AD606A331
	for <linux-hwmon@vger.kernel.org>; Thu, 17 Dec 2026 07:45:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE3AD606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qdpLMFHT
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so4728655e9.1
        for <linux-hwmon@vger.kernel.org>; Wed, 16 Dec 2026 23:45:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797493500; x=1798098300; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0TNjMxNLCI0iy7Ntmnr/N2D/aclXk+Ws6nazOJv1ojU=;
        b=qdpLMFHTrVa+sDoK3fjEO6UTWiMIwOk6J/xD6Ei4ED/MScM3qmu2YiLbkqJnZ2UPMW
         O9IxwiR99MRwhAXZQeJELnDRrziHDIg96AUiCh6o7NG8tNJJLFdjOMkNnBOm5LpnYysg
         H1dkegrtHn2BDg5fA2VAa9Ko/dZ+svNuzBAB2WX8/m2JznCvJKeSV8YKGBu4leIP0Vmv
         vY2inqeYsmssFR8hgWI0pxVwS8vDo0kP+tYWVHYBH1x7tg6nFG5/PGqwCkSLqXmIK6vC
         IvyowaxDb5EUzS8feNqA2/VFaHzlY7xCsgKHIFZZc5hsKOj6qJ2u40/1XtXjlmHDS3Fz
         h7Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797493500; x=1798098300;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0TNjMxNLCI0iy7Ntmnr/N2D/aclXk+Ws6nazOJv1ojU=;
        b=e6IR4KyAw9jfgobAfF9kZSBTMjix2aLO8x/EWnyobM/ArR/2GhWd6SvvY13Ytt1z+Y
         ouVbykZOK6udlloCOH6nTVQ5Ro4nZWU94nuBi1sF+RyLnpwwdLqAvnKSFLR3oOZh86nX
         WAp22kP0CpBT6xQtz+5aeDoYSkpHf89QNEsADYCsbt+8yoyzqAoSmDtle6xs7zJxzyO8
         2jAcYjfTvdw1TkTwON1qaPESj+P4X3OkMXOiZfBSkJYQjYj/kK2i7IOpNN6qJ/cAhc+q
         fjnZg4a1l3dLCo5pIW6SLNK7PiGj6lvf4q/5xZxypMXO6Iy1h8XRkWzqWIo95gxpv4UW
         nREQ==
X-Forwarded-Encrypted: i=1; AL+hErEaDj+wUxwMpMhe3/aR1aj1dGIcqutw/rr9v1cPov+TP6FNWcqLX3x5JgfVxBALFw7k94jPK+aAl0s4lA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHER70OKHKjQqMlxMntXvoOPlUACB5Tyx4ob0COs7BCDLggqM/H
	w2sSK8ZXhuayiSG7i8zqCXg8MdmPLlFNRvNK2///Q79qa15X065LD3ao
X-Gm-Gg: AZFdTZc9L2jBqTpCFeoYIa1ijWxiBarwsxM7s+TeRBIGpvK4YCZUUSG/nwEqi+MOxuJ
	sDOO0/BsRJaOvBIV1Fhe12AtfFa9Q4QXSLNtRUvTmpdMf4kLE85Cl9dDevKcIyDwbe3YiSeXSXO
	s7mFal0EWK8FjtnKavfluFFjp/X7WH5xNuyZV1qvxesYDX+CZnaIjszg0ONlX3mPOzQcWsGPHEl
	/7wU+9QyrXFXDzLu27ud5n9cq2YDn1ya+5Kg9vAkY05AsKjSUsx/RrgMqbD30P091HCKlBF25aa
	MKgBrlp2fK5guzm7MU1FSrK0YVZYS9cExIuq+MOHdOustMwhRe7LItPwINyVi10XthFgP09Qp8u
	S+pBuLOpr4JjD5sBXHzArty2l9YfYZps8ER985MXnDkwHo4C8bVrZcxpYCRYb+KFBlk1bbc3V06
	lNtbF/G6TLN2YL52QuQP/uIAJ9osb2cckiwOOfitp+rmZ3ZewDrDLad8M6baS54awW0SNSUU+Oe
	h3r+YUZ7YScMBJSef+HZFoZGXMMHifzgPEqRIVbHlJaO9+y9GVVI01wVLgpGZHUtyg9H32ikuIU
	c55tE5krmkO331BiSY8KcySy5GUTS+5a/dsUdyFw95i00SYx67vBspejF8Tk8L8VLwkO2UX7N+H
	M5U4EIo/V4qttFDUVhH4V5zyMQ4w0Zyg=
X-Received: by 2002:a05:600c:e556:10b0:4bd:93a4:5101 with SMTP id 5b1f17b1804b1-4bd9e0cf1c3mr10832965e9.28.1797493499835;
        Wed, 16 Dec 2026 23:44:59 -0800 (PST)
Received: from thor (cpc113486-wiga15-2-0-cust816.18-3.cable.virginm.net. [86.24.175.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm200464955e9.3.2026.12.16.23.44.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:44:59 -0800 (PST)
From: Darren Horrocks <killallthehumans@gmail.com>
To: linux@roeck-us.net
Cc: killallthehumans@gmail.com,
	linux-hwmon@vger.kernel.org
Subject: Re: [PATCH 0/3] hwmon: (nct6683) Convert to hwmon_device_register_with_info()
Date: Thu, 17 Dec 2026 07:44:58 +0000
Message-ID: <20261217074458.194382-1-killallthehumans@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <d44fc716-1c9e-4e19-a9a6-da8783e3f5ec@roeck-us.net>
References: <d44fc716-1c9e-4e19-a9a6-da8783e3f5ec@roeck-us.net>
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

On 12/16/26 15:34, Guenter Roeck wrote:
> This is just great - thanks a lot for the effort!
>
> It is too late and too complex to make it into 7.5, but I would like
> to queue this up for 7.6 immediately after the commit window closes.
> Please have a look at the two minor issues reported by Sashiko - those
> will need to be addressed.

No problem. Honestly I'm doing it out of self interest, it's the chip
that's on my board.

7.6 is fine with me. Both Sashiko issues are fixed in v2:
https://lore.kernel.org/linux-hwmon/20261217074242.189824-1-killallthehumans@gmail.com/

Thanks,
Darren
