Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796168496;
	b=cPNn85rh7xa+D7AuXtUxSAqsA/Rw2EVdgOmm/PY4FLHuweIM2yVzaoz9IQAAVPyGB3ge
	 lCiqgEL6UXnVSUMV5qZEQOk5ZX468pimNlyYdl98TUjhwN2ikaawyrsGLgIPNVyMajOUW
	 6H25LTmlCjNmiP9sGnYBQRpyDAMmTNaJlErJPmCasIuq7X2edhFNG0lSxTiGm9nrr5r56
	 EEK7KXrHUL+We4CYlwb1Rmo1vfP79IUWvrlJ7t/FJ/AY0o3GRXzAXa4ymE8zmnS+0sAb5
	 rCEGXxZI1fQdmv+L6DJhsCO0za/2txSuBieJNdSOhNiVP3BvqqkqCANm73iFl2zgnrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796168496;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=sJE8Ij7FO3fF7V1xr1+wIhskc7iACuiqT3/uxFBU6W8=;
	b=m5Y6S9Ui7FZZtPJNGKyCXWTqnlpam7GcUzv03Q4K7o+8uLeSYONHuJSuzz9bAnXuvO1W
	 E24Hd2U0or6IjIDzBTMEcgItUj+QKEyjxi0Pcn9h1IYHVhQMdVe13Z4dfcM5434CLmUe3
	 AQX/b/3KWjxDvNW1Biyb7Ms48y95SRRnDXJBpSdIqdQg9WbIl903RYMxibZoMFP63al0c
	 2kSUhol0rM0IVbYKJNiSvjFzYE7hHOjWkxRgMyE/VtZnZW/TtNm6YlJ7RCN8iKhmMii4n
	 8y9u6qauVl3HeJjxwHM/sHRQsGymdCCwPjXRuhEpQ40UUwZ7QgVhF6206xnWw1n8i3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OVNcyWTQ;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD73606A322
	for <linux-hwmon@vger.kernel.org>; Tue,  1 Dec 2026 23:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFD73606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OVNcyWTQ
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5363316fa0cso129219741cf.3
        for <linux-hwmon@vger.kernel.org>; Tue, 01 Dec 2026 15:41:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796168495; x=1796773295; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sJE8Ij7FO3fF7V1xr1+wIhskc7iACuiqT3/uxFBU6W8=;
        b=OVNcyWTQm2ZbOhg8UeILPt4Mz1yu9+Ba3OHoAzG1K11XDy88vQJlIbiiIYTNHdwwX6
         44UF5d/zbeInoewAEFEPqi8G933TZB9jVg1VjB1RVsp9oFp6v5R/e3sGSTYpb81ltnfm
         g2OR9RH1cHgl5zgDOP7Hi0anudotqZQkWf848T8Kz3k33ehxJIhU9jWB01VH9yVSGuWj
         38kgOUx4LUyNdHcVKkiCCsdYo6XQeXmDTCHOq4Kb2oNDi/Ol9agCJ6iAZuj2U/hdNUw6
         kz5sFopcZPOUoj1GgzKUEqV+ySNrFpKgLMO3a7+ticLKtihk2BW9qhf2O76k+irryy/q
         jmIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796168495; x=1796773295;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sJE8Ij7FO3fF7V1xr1+wIhskc7iACuiqT3/uxFBU6W8=;
        b=YJmYzBDacwJ2uRY8YrAkbeazzPJ18XhEfotxA//ukQprwIHKWI4QrWYS6CM75sPHw1
         eNl47+kQM0y6LBCt2xP0iNqZ9vNKSy7cIRIzamjIB8JfdWEkpwIZ+9qcPTdGOfz2MFZN
         7fjMU9kwlfEiN6LHi7ai1OILoYdkPPN2+8RrsDJMdctxy1QSoX+0j8vXQQKZuC0B57mF
         QFH58tYdL8/i+KHMRrM8umN9Wr0L6P8b6Pl4RYa9ODmODVq3H7b2yOjA7mM3khJcBDU+
         ksgYTz90zOgzvk5l056oS5o0gi4vylVeSrc9ITWDXhv52hajideKFfuCNw5T2uhtO63Y
         v0/w==
X-Forwarded-Encrypted: i=1; AL+hErHlzQqJRg5MpaytTenNydc4PcSIFfpIL3DtiJueGhmTLQYdBpxgBOUbqmIAH7KTJjhVc7xdUjyva1RnXQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9jWbisv+9hy1c9k9LqrhNDiBXDP7BA9tyU3hD30Uiu25g9DewB
	eLcpJxw2OWXOZ8TxdQbSwEUSaZzEHCYggCIqJVIiPwZ6NfEt1hOUozCOrK8Shdg=
X-Gm-Gg: AZFdTZftp6Km3adOhvu6bv9jneeLZf5eO7MmPKVeCNsmdPoTmIsJJif47/Uf1BvLgKY
	N6Ix+usGxAmjZFS0jTe/7eXw+lgEOx8Ytl60feylbIb5ATydoygfsM0rX3YTbS7tH6tujdUqKvC
	tx9lIa2NCiUNgQ/dtq1sPpqay/gGI3H5KOTxzt956zwuqsNCE9sW2VQg14evfzXEbwEPiFHt2e1
	yWKPNxVx0xvngexJZ0yG76dGI29N1IAF9LKph4nJVSoNaPLQj3mQsrO8tYt07GLNhGa9FlDPzEk
	khSthwWOjyKvMM8RUt/Huo2ACwkSXedPEwFKaEJjjU4E6YoB2oTxdZeTr+P5j5mKVAVwlDRQV9k
	egw6JkfQ7TQ0KQMhtzhSUHPTPGX1puD58FIGtl5zqY5V49Z9JYP7SDou7qEm/457DyD1j0Yygc+
	fJtnW2WawM8gTlgMJIW+OLZBxbflm/XC4g3E4+z5E12dka5I6xp4MuSuHv6WUBBWizkLNKhHTpC
	qFbX9uoaw0B7R48APLz9xzGc870VbQV/jMl8qCgXEfcs0ZLMBb1bhSYudHD/TnvOnAv3fOVyzWt
	SZI7
X-Received: by 2002:a05:622a:412:b0:537:a19d:41e5 with SMTP id d75a77b69052e-55d76a5b313mr724774191cf.50.1796168494765;
        Tue, 01 Dec 2026 15:41:34 -0800 (PST)
Received: from gmail.com ([2a0d:5600:24:6::13])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d788ae02fsm317270951cf.29.2026.12.01.15.41.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 15:41:34 -0800 (PST)
Date: Tue, 1 Dec 2026 18:41:30 -0500
From: Kyle Meyer <kylemeyer0000@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>
Cc: corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
	linux-hwmon@vger.kernel.org, linux-doc@vger.kernel.org
Subject: Re: [PATCH] hwmon: (nct6683) Add customer ID for ASRock Z790
 PG-ITX/TB4
Message-ID: <aw9bKpMUvr4lqr_S@gmail.com>
References: <aw8mrCT3wFLjeKFc@gmail.com>
 <73c92edf-8237-4daf-bc5f-ab714725d1c5@roeck-us.net>
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <73c92edf-8237-4daf-bc5f-ab714725d1c5@roeck-us.net>

On Tue, Dec 01, 2026 at 03:27:04PM -0800, Guenter Roeck wrote:
> On Tue, Dec 01, 2026 at 01:57:32PM -0600, Kyle Meyer wrote:
> > ASRock Z790 PG-ITX/TB4 uses an NCT6686D with customer ID 0x161f.
> > 
> > Signed-off-by: Kyle Meyer <kylemeyer0000@gmail.com>
> > ---
> >  Documentation/hwmon/nct6683.rst | 1 +
> >  drivers/hwmon/nct6683.c         | 3 +++
> >  2 files changed, 4 insertions(+)
> > 
> > diff --git a/Documentation/hwmon/nct6683.rst b/Documentation/hwmon/nct6683.rst
> > index c47b0709c5e7..afbdeb3ac33a 100644
> > --- a/Documentation/hwmon/nct6683.rst
> > +++ b/Documentation/hwmon/nct6683.rst
> > @@ -66,6 +66,7 @@ ASRock X570			NCT6683D EC firmware version 1.0 build 06/28/19
> >  ASRock X670E			NCT6686D EC firmware version 1.0 build 05/19/22
> >  ASRock B650 Steel Legend WiFi	NCT6686D EC firmware version 1.0 build 11/09/23
> >  ASRock Z590 Taichi		NCT6686D EC firmware version 1.0 build 01/25/21
> > +ASRock Z790 PG-ITX/TB4		NCT6686D EC firmware version 1.0 build 01/22/21
> >  MSI B550			NCT6687D EC firmware version 1.0 build 05/07/20
> >  MSI B550M			NCT6687D EC firmware version 1.0 build 05/07/20
> >  MSI B650			NCT6687D EC firmware version 0.0 build 09/27/22
> > diff --git a/drivers/hwmon/nct6683.c b/drivers/hwmon/nct6683.c
> > index 3e8c4db0ce1f..1f3ae44e6f97 100644
> > --- a/drivers/hwmon/nct6683.c
> > +++ b/drivers/hwmon/nct6683.c
> > @@ -184,6 +184,7 @@ superio_exit(int ioreg)
> >  #define NCT6683_CUSTOMER_ID_ASROCK5	0x1621
> >  #define NCT6683_CUSTOMER_ID_ASROCK6	0x1633
> >  #define NCT6683_CUSTOMER_ID_ASROCK7	0x163d
> > +#define NCT6683_CUSTOMER_ID_ASROCK8	0x161f
> 
> NCT6683_CUSTOMER_ID_ASROCK8 and NCT6683_CUSTOMER_ID_ASROCK9 are already queued
> in hwmon-next. Modified to NCT6683_CUSTOMER_ID_ASROCK10 and applied.

Thank you!

> >  #define NCT6683_REG_BUILD_YEAR		0x604
> >  #define NCT6683_REG_BUILD_MONTH		0x605
> > @@ -1250,6 +1251,8 @@ static int nct6683_probe(struct platform_device *pdev)
> >  		break;
> >  	case NCT6683_CUSTOMER_ID_ASROCK7:
> >  		break;
> > +	case NCT6683_CUSTOMER_ID_ASROCK8:
> > +		break;
> >  	default:
> >  		if (!force)
> >  			return -ENODEV;
