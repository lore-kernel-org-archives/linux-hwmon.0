Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797598184;
	b=rOi8NmhMmcaI5Co+H41izhoBFmBc3uAbvooxBBboIpg1LO/vRWOSQHGFMjvX95RciNkG
	 1l416D5UiUBO1jUjm4dXgT54Png3FzWji2Pzak2cKaXEWYdCkfLxGkKcpi2Do0EDleBFR
	 pAobVncdZ/qtT19YUysyUPIY+ui5qIx2oLoq33sFCh+jYRRL3kVd3Gszm00lNSAwjj3kC
	 sovksvaEBQuJKAKiShg7mM6tMukBwmSdoqqVsU5i/iJbYwKD6JJYPjuLW7WPBy7Y/+U70
	 TB2GTmFgeAz3W6Fz6UniO8Za1EIEW/cPdFkuB7n2bwCeYwQ3LO07juRST+X+KNirfJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=wv5RSY6TdjgVaw1lwomnDtldTLd/kfymRjFeEpabn+Y=;
	b=GSn52ndPKMLsq/4YkZKaREVtAPHr7EC3L1rM+Bj5oa+SQ1JFQJ5atUxI4fCyVN3yyQdP
	 64KPkW754/6ZamqdJRu1kvXf7Kh+l5t2Gmbj7R1p2G2GJHvIop+J14pnyq9ccmuiMqdV5
	 UjUKdXvPmOJczaK7nxvZ7I3TiQ4isDdbyAanchl9AEWe30lTbxIGt+n47Gpm58sqlJzj7
	 GWPHGfXTe+hKeEzbS9OGQ191hTgL5amvvSOQFhu+u1v1mYBhpm7O6Pp7NRdmVs7GxhAnh
	 tcLtLM2nHKG0VieDOlXJmwidYPweEmELRPuRT5cVGS/K9s/MIvVhDcndLeQJmh0Qsog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pp034pkV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13874606A6B7
	for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 12:49:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13874606A6B7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pp034pkV
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-680abc553baso529290d50.0
        for <linux-hwmon@vger.kernel.org>; Fri, 18 Dec 2026 04:49:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797598183; cv=none;
        d=google.com; s=arc-20260327;
        b=Z94tBRDbZ6EU1fyQjgogFexE9VtUclDd3duPeSFISoh02X8OzFRe9KTiE2Y7o8djaX
         Y7rp3cGsCRXICFQ2rEP7DtWgK6FyF0lvsXzmOlNAhUUfaylNrNmcRJw5Se87U7yYLqML
         tt+5R3Cugi6KujgragINR2RUHiuxFZC98D82yjtZWMf62ovjoAYeBKh5nbg8dtfi4oHW
         jw3ZbNiRi7znDgbLbTLglnnKkcv9sB/ZLfbsK2amvYhhRU7qV0+v13mKTAy33ekjWIz8
         DxGI9ppiH03KDsrjXXmnMDEivdPt3fUacR1lw5KSfCt2yVhkp7EJ+5RrLj1QvW1Oyq9i
         cHng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=wv5RSY6TdjgVaw1lwomnDtldTLd/kfymRjFeEpabn+Y=;
        fh=ThNh1auD43bDptWuovtxoE8pGtl37YLaIHU+YgLBEcI=;
        b=G68sQxTXt5zmCxrZvRFlKqCrFMs73w2ItkTYw/Ltw9l21/9Gg0H3Y5smXUDv4KrHgD
         0dEruYyIclfj0PT7cuAUCijYVuhzAzEcd8Z+XWjL/UC8r5nhtppX4nwoT3rQZi/lTPCL
         gqxdeJ1b431sOBnnbPXFkYcHMeR/W96CsHkIGoflzW1vzteMXSmdOnW2kzdnBMK2RD5d
         sYUP5Zbzn9i8XZfJ/e1fezD8fmlp+fBl18fKcCYTWmFZDJpNQ5/7+jrjNPdYdhtg/Hu1
         +QrkwhpQ3DQ4m/mX2N2GMXCcHUgMUZrT4GHYJAmjsrH9J81O3yPvaEZd54g32sqS3h47
         9lxA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797598183; x=1798202983; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wv5RSY6TdjgVaw1lwomnDtldTLd/kfymRjFeEpabn+Y=;
        b=pp034pkVK8Dyen1qWmdleDR3sTHyUcW8YUK1XlKJvz3pnm3V3SxsYE9zu8OLdQ5bgF
         PEESHq4+uQp/qzaQOJwu7JHlcfq4GOWJqDv+8F//Pr4CpOjLSevraBkBEk1vicR5U7PJ
         5ALdnMEa6OLvIMrKXj55zVQBfX1UJ4tYn+UESH2lWGoMN504OOE0JK4WFnx6QT0dEPMW
         cpIA+4rYPFHWdzC809PHCNPx0IezjHEStmMex50ZeyjmXSEf9GTO+0qmB+90nsmosrVE
         AClAMbb3GCSeO8Oo54l3DjuOS9fFaPTEZaZ2Fcu57k3L/ZVgpCqXccXmovJbNwVMgRsE
         5t+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797598183; x=1798202983;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wv5RSY6TdjgVaw1lwomnDtldTLd/kfymRjFeEpabn+Y=;
        b=qIg9a4uqhYlQKTCTGdc0loPoCKOnclL8h2GAAzGgkezxpKC/lmwSulO9oGs/TMEqaM
         4llFJEBPlpXVHmUFfTS0d8ES4uvryrRLSjBC0tTtPdIccqbJ3hYXUnPzUq6PTrKUWopN
         OBXrQGmTVqac+G+qwBe/SXNdu3cilUqO6niG9iD+1ygMq9Gzacil8v85dKmzYfqYKDjX
         8FR0qrNwrIU8GFmJgghmB6X3l8uXmV6Xt0B4F4DtaIbijkNvMWQZhD3ds7m7V5KkGunv
         FudtJ5qQ1qG7yRKgAaqUT43l+y3/iDz9DGJfw/CFnOpOLAyL7WCtMEYHCTjew8suafmX
         0RwA==
X-Forwarded-Encrypted: i=1; AL+hErEasZmICDGv3MxV0tOFMSyJdITZitdFnSbOce4N1iGTUq5q+GMBnghZxY71sA/BfaO3gl4N6N3Z3VhdyA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEVAuPsgtrFKWdwE+AlFaP+GSiCRGuX0IEymU2ndIuwgPyZNscQ
	C0PURmgjV3y2hkVxTv/VwfhbKv4JmqfaRVRjI9+cMiaj1or/iqFHfP+E180s1AK+zpjBBKTi3UZ
	f3vQCgraocMBYBPde9k1Wi+JfhCTsyhs=
X-Gm-Gg: AZFdTZerIN7nmAJMpA/56ra8qvPHjP4wITQj7xvr4xbO6PZdO2rZq6bK7OmkjzzF+uu
	kQFHxLVBt3wev3+j6sq5KNQ7Bz5dXltL8cLn19xgdTJpCw1pEaoO6P8IlhmakUbYWab6g+pxSDg
	YH8jX9La4/QuvZtVXd6MJtWJ3afunMToiyNZUHOURU1LtPyqoN7E7G5UIs9stCF6tjGaSdpJcXC
	VI4TDuawa3HU/JYHCwjvBtaDSMuk7GlAUf1d+YzL2RExJHu1YdzU9LVtYjaAUc7kzEG4DDfKb1P
	DMEQsx8L4HC6LsPMf1y7qhg9vmHZsotrY64E1kXS3pZiiruSmi4Mlkryb3VDWNoGFbPM5nmmLJG
	1A524bqr19G5m8Amc6xN3DqUMNe2tFvT3HTWt+WQGNJTqZ+2coSUeOy7fRUXIlcOKnQcqqZVsMg
	PgTDdPFdMbBnmOCDlLKtl2xjq4nYYBSobKGdOSIS8DbJrdnEZ8
X-Received: by 2002:a05:690e:1aa8:b0:679:2d53:618f with SMTP id
 956f58d0204a3-680bd5e67ffmr1603219d50.36.1797598182917; Fri, 18 Dec 2026
 04:49:42 -0800 (PST)
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216-feat-lenovo-wmi-other-fullspeed-v1-1-2eaf4edbcd16@gmail.com>
 <179752762327.969794.12324754289861664185.b4-review@b4> <20261217173152.992378-1-karpenkovladyslav227@gmail.com>
In-Reply-To: <20261217173152.992378-1-karpenkovladyslav227@gmail.com>
From: Punnay Sharma <punnaysharma805@gmail.com>
Date: Fri, 18 Dec 2026 18:19:31 +0530
X-Gm-Features: Aa3M54rUhRrSgaKEoXhPJ_pU87j-sGROE5DxZXZPBlPArDokMx042uuce8GEuns
Message-ID: <CANw-i3mLu6eA-aRGSh7skx8m0Z_-SKxhtw9a=B-6skOrC4Ni5A@mail.gmail.com>
Subject: Re: [PATCH] platform/x86: lenovo-wmi-other: Expose fan full speed via pwm1_enable
To: Vladyslav Karpenko <karpenkovladyslav227@gmail.com>
Cc: Rong Zhang <i@rong.moe>, Mark Pearson <mpearson-lenovo@squebb.ca>, 
	"Derek J. Clark" <derekjohn.clark@gmail.com>, Armin Wolf <W_Armin@gmx.de>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Hans de Goede <hansg@kernel.org>, 
	=?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Antheas Kapenekakis <lkml@antheas.dev>, Aditya Dash <mradityadash@gmail.com>, 
	Guenter Roeck <linux@roeck-us.net>, platform-driver-x86@vger.kernel.org, 
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Vladyslav,

On Thu, Dec 17, 2026 at 05:31:52PM +0000, Vladyslav Karpenko wrote:
> Punnay, my LOQ 16IRH8 exposes both Fan Method and Fan Table Data WMI
> devices (without Fan Test Data), so I can test your series on it as
> well. Once Rong's v2 is out, I can rebase the reworked Full Speed patch
> and send it for you to carry in your series, or post it on top of yours,
> whichever you prefer.

I prefer you send it to me and I'll carry it in my series.

Rong's v2 is out now, so you can go ahead. I'd also recommend using
b4 and setting Rong's v2 as the dependency, so the base commit and
the prerequisite are recorded:

  change-id: afe665eb-lwmi-fan-pwm-b8b14099b062:v2
  base-commit: e3a6a03b2eae1417a60aaf995e16191c47390ac5

I'd be more than happy if you test and review the series as well.

Considering the current cycle timing I'm thinking of posting it after
v7.5-rc1, so there's no rush.

Thanks,
Punnay
