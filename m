Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036825;
	b=cDfpqdPg1wUw+lT7+yp4E7dMBgUqr/e8n8ZqTPtFS1Ol424bRsj6+b93OQ7iP6ka5RCP
	 akAgTWS0PBCFehbUCAZfbpyUc4/bwz4eRM/uqhIO84t58rTZKaqziy5+E9kzQIgJENbbJ
	 rY1tm7DiGlUvfTNN3NOgmO2pNFW9axMXdLOZ5j553vne0BvSRF2EbVR4DZ03jaOQo8OCJ
	 kiYM58E9DzO5/MhNWl6OC7afq4/neKGFs1KM9TpoS8eUpd3mjVMthGwuK+j4MNuwFo1Gm
	 f1KfdtcA8vZ23kDvdjcrDZ1E1j/IEgyjisqyR6/LwtrZm4sPz9JVGg62DU1izwnnLIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036825;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=dv5rzZgRb8+2ZgZiDV9HB1z8wBq0ZFwq9KCrUG07bC8=;
	b=I1EFLIZAy3cs9aude4UJQzKja3P81Ty0E8Phq4WAFgrnYTrClJs2QoTMCTiRZzYa43eR
	 X9VjqtuVx3NWEigcwce6NIzq1BIrZ0t61KF1W0Wtpi6EvzJMF8qP6YaOE1HUmk9uAAqk2
	 B4azs1cLB4DXo51Idn3s4J1fGP/QQ8ZMIX9vEnwIGl/E53upONOqQ62z5rFonGk2mTiU/
	 021nC2Am5qC33MtcjmQWQ+Dszw6aUZ7Yl2SjLLGP3QhySfm4LC7GW+PftTnFh/FJSnAcL
	 U2nxxEQBxZYyfZxI0XbzBdhcJXWlnxuGelDlpVNpLUv+B4Yq7zPFkw7to30TG91TW9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IkghtJsZ;
	arc=none smtp.remote-ip=209.85.217.50
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DAF1606A31A
	for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 14:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DAF1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IkghtJsZ
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7dd7535c137so512905137.1
        for <linux-hwmon@vger.kernel.org>; Wed, 23 Dec 2026 06:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798036823; x=1798641623; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dv5rzZgRb8+2ZgZiDV9HB1z8wBq0ZFwq9KCrUG07bC8=;
        b=IkghtJsZzOgcyAwmLzNWtXk5EVPNhrxoZCkyZyvqy3VCpvYVNFJS4n23TCoWQYzjf4
         ugcuWK1LGjOc45Jis+JHTpPXbtDz8pfYQfYlQuB3d/6G/Rjm84imgcGC14A6VARYX71J
         GevRbjj63z3b/F2Wfq/IxWhFcVJMZzHGPkjm81fJ6cEF7Sl2Ld14leOLKzTWu64ixvok
         lnd/tlcCWM3jyIPn0lGMB2q1xAiwrN8Okj8BSZsZR6kZzCgSNArD9mzRXE5uDPn5POlx
         +68ranEx9RD56T5FkGe+Kyjt5GUVXnDXOTmBpShiXgILKQPukQA7vzRru5OQgqeOm5wz
         oNdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798036823; x=1798641623;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dv5rzZgRb8+2ZgZiDV9HB1z8wBq0ZFwq9KCrUG07bC8=;
        b=VMFoLrKcmCEOTEa5x/vuL/KjABAFgQkpxJWlW1qd/4qQuVwOJe3m913kO4Z2kJzEBK
         kUBPQXymBhommPJfYkF48iJry2392yMHGMCv+lGbMeobGDVsNLgA+yT+QvKScfupbJyE
         3QVoAvDiODK9WYzib1Z2cSxSWCA/4Cqm15NOX7cuxMFV5YgVIH0DJN4Xo6aoVgi+IcKJ
         LisUSKEBjXFLmJVV6FglFSlc5o3TpJOrrrPVNUiJPa/pxmAZQZ41y2d7ZeX7UXh/HagI
         Fe94Nsbd4k0uh8ScuOwNdhfJ6nvL6RCKlcMkeOdnv0dfCSuf3wXPuhc8QcCVt8IIu0p7
         3FEg==
X-Forwarded-Encrypted: i=1; AL+hErGSnY/ITGS3gchUUG/TbC4yGTHj48KwZvccOADYWWI6RVMpUA+bUltgZo+1UPZCkA2g+Vq77vrTZW6v1g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHsPVmnEXdXrG1GY2Tph58vpAPIzVRuc5Iu0dJA1r+p6YVv4gZm
	CnHo0wizg6K/zgHPHS24uSKSr27dJCpyu1sNw4l+KOR/etJgCkWukfEp
X-Gm-Gg: AZFdTZc/CPhqF9SzxZA7eOtGUjrpPorFn3iWgXFzblNoQA/JlL3rvOXdbfIXH48jC0o
	hSiMJSJzEMeJ7ttgCYMIWGtUw72MDcpXLTFbon5NKKuh/MSnlpM/kexF9EoLlcUgi0qqnXV2v7r
	xDxYfFVhvd+ccjnRvsA+xVj25zzgeZsSRbceaaqfu+KHmcCbsbGyAeeoTDNCbyE1G2TRr0Hm4YN
	11RzOXvlAcJDu++izPr5l4NpqUbA+kUG6WyNnOO6QUnb9MO5zm1B4p6C567zvnvDdZ81rrRV4rQ
	Hsn0uLdDDghDtSTyhfknQEhrx6pz3wqkYcad4mH5JDYRZgI3+95X1e68Wlyuv40RaBn74CbvRPd
	oVSgNoOM37OE+cWXU7Zmg8JSWvUsExECF1H/9v5LM19CBJ/m4ZwCTcd+lVIHiPF1MDeeozT2pYd
	QzgVBJ5KVL/3cOGRjy4T6oiLkNf98CjLYp5Y39eQZ5L1SJKIZm69D52jp8RgmDUSWAXC8zsIRE4
	ym3Gc97n/j6CoAdXgqN9c1BZJEOpxmcJ/GF95OUIVjXASDoIPeUZ02QBg3d8QcTeo/xNluyeLza
	rBn4DIYjwfZ3RouPAZVhsuMt3gfLYCXVs4kdWv42pK/5SFW8Zi9r2EAJw8ykh0X3qOzpi2PRneJ
	skrQ46w3Nkt5n9rEBf9H1DoPBBtaMwjZa5Q==
X-Received: by 2002:a05:6102:3e90:b0:7dd:7c5f:271a with SMTP id ada2fe7eead31-7ddc0064d49mr1896825137.33.1798036823493;
        Wed, 23 Dec 2026 06:40:23 -0800 (PST)
Received: from localhost ([2a01:cb20:411d:7100:bdb7:ed5f:58fe:8dbd])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd908c8b78sm4355873137.7.2026.12.23.06.40.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 06:40:23 -0800 (PST)
From: Jerome Tollet <jerome.tollet@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: veghag@gmail.com, jdelvare@suse.com, linux-hwmon@vger.kernel.org,
 linux-kernel@vger.kernel.org, yahoo@perenite.com, brian@bmak.me,
 vegard@stonegarden.dev, stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] hwmon: (it87) Select register bank 0 on IT8613E
Date: Wed, 23 Dec 2026 10:40:04 -0400
Message-ID: <179803680451.12650.6541914022071832815.it87-tested-by@gmail.com>
In-Reply-To: <aab1cb4e-29db-47e2-967e-944d35a65d34@roeck-us.net>
References: <20261223112410.48011-1-veghag@gmail.com>
 <20261223112410.48011-2-veghag@gmail.com>
 <179803164996.8367.8201755523464244673.it87-v2@gmail.com>
 <aab1cb4e-29db-47e2-967e-944d35a65d34@roeck-us.net>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Wed, Dec 23, 2026, Guenter Roeck wrote:
> Your call to make, but if you want to be officially acknowledged as tester
> you would have to send a reply with a Tested-by: tag.

Thanks, Guenter. Please add this to both patches in the v2 series:

Tested-by: Jerome Tollet <jerome.tollet@gmail.com>
