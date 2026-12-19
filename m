Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797647042;
	b=PSeIaimXjqNzKqtOpSiA+oN84TcTdVEa9AWwxPJz63z26ww/ZiGWu2dbZI8V0MUJlIYA
	 cTtJHaOmeTjjWVfiiLA7lLFS8lGgYQHTE9azbhog2gAcR5NoQMencL3n1tERnTSqawXQx
	 ItUqSeR0vf8QUZSJSnrAZtNgjKXcAzdyaqpH2MzVH8DYoJdTjEjReWG9i6gDT9/vhiVqy
	 R5DjcqQPySw2IQRAqhPZUx9m/6knGDj0SCox7yY2vfeFwjJL5itY7l+hen67pIpA1hOcv
	 HCZXaudgZZWEZLnw0ouBe6+GBwgSquaay4wnFILnXLKHXSKTLBiKs/7Ih9p8eWtxxPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797647042;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XigqF2YdcBMiLcvE1/i0+pRp7lyR0B3pikb9e6qYuOI=;
	b=XZwVAlUY6DoSwdmAfpexRze8pJjIxILuYBM+pv1nwvJv5CSvwx3qI8UdIUPevULxSzPv
	 fhJxhatojdWDw9qV2IXHwc37zlrEPQnqZHThbXoSo7DvxhK5WxmkoRZPH9byoI81JXXzN
	 sOcxUeCgpJt7gWs7pfkDEtIziTJQ8yt6X//cOzx8w+Ypwc7pacFKOjXZys+hTbhOBuf9g
	 gSs5QaRB/0CGlqlrS8ESX7vQIsxmX8ULjvcNtUEd1tSDbHohAPrVOdNXGOKw1TmpOTxQi
	 pYaZdNouuPzjSRN4qS/XV1yTneCvigymBwoZ6Ify8mo3cgaZRaboCIItWYZpVhWwIhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PVnPrTgL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72379606A32D
	for <linux-hwmon@vger.kernel.org>; Sat, 19 Dec 2026 02:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PVnPrTgL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C45C81F000D9;
	Sat, 19 Dec 2026 02:24:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797647041;
	bh=XigqF2YdcBMiLcvE1/i0+pRp7lyR0B3pikb9e6qYuOI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PVnPrTgLa6xYAQCFhdg/Kq00hPtM5n745ldTt5bz0c15G540AWkWo/RgYJqvU10la
	 xShUwUiLYM4z9a5LWwXTq5nzSimJjZAAg/VUKDNukUv6dJjaR2Ke27GvrATca//re4
	 dBxOn6r92ITElr478fV9tvpXuE2x2OJr2Dd41hmC2alNtNNG5owZTq49V4DmQGWfmM
	 /LTZFw/Ek1SJXy1CeS4i94gN1FYnrDT6er36DyEHM9HdwmtXfOU2OrMPFefMn9j7Ws
	 msnC0/R+IJ29PlfogGAEtkraZUhzHw+1bvLBHrnI2Ewnp1Sy3b+59L/hA0Zw3rF8x1
	 miTuokB/Mp8Qw==
Message-ID: <sashiko-outbox-278914@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] hwmon: (fsp-3y) Mark pages as virtual
Reply-To: sashiko-reviews@lists.linux.dev
To: "Arthur Korn" <akorn@google.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <ff34ef5cd310a5f1ed5cf5aaa6aaed36512c3f5c.1797645133.git.akorn@google.com>
References: <cover.1797645133.git.akorn@google.com>
 <ff34ef5cd310a5f1ed5cf5aaa6aaed36512c3f5c.1797645133.git.akorn@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-hwmon@vger.kernel.org
List-Id: <linux-hwmon.vger.kernel.org>
List-Post: <mailto:linux-hwmon@vger.kernel.org>
List-Help: <mailto:linux-hwmon+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hwmon+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hwmon+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hwmon+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 19 Dec 2026 02:24:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] hwmon: (fsp-3y): PMBUS_PAGE_VIRTUAL set without
  write/block-read callbacks
--

commit 1c9cfe0cdb52b051fb6ad96a159f2a98db0eae37
Author: Arthur Korn <akorn@google.com>

hwmon: (fsp-3y) Mark pages as virtual

This commit adds PMBUS_PAGE_VIRTUAL to all pages in fsp3y_info[] for both
ym2151e and yh5151e so pmbus_core does not issue raw PMBUS_PAGE writes.

> diff --git a/drivers/hwmon/pmbus/fsp-3y.c b/drivers/hwmon/pmbus/fsp-3y.c
> index acce713a1ca3a..47820f85dc798 100644
> --- a/drivers/hwmon/pmbus/fsp-3y.c
> +++ b/drivers/hwmon/pmbus/fsp-3y.c
> @@ -177,9 +177,9 @@ static struct pmbus_driver_info fsp3y_info[] =3D {
>  			PMBUS_HAVE_PIN | PMBUS_HAVE_POUT  |
>  			PMBUS_HAVE_TEMP | PMBUS_HAVE_TEMP2 |
>  			PMBUS_HAVE_VIN | PMBUS_HAVE_IIN |
> -			PMBUS_HAVE_FAN12,
> +			PMBUS_HAVE_FAN12 | PMBUS_PAGE_VIRTUAL,
>  		.func[YM2151_PAGE_5VSB_LOG] =3D
> -			PMBUS_HAVE_VOUT | PMBUS_HAVE_IOUT,
> +			PMBUS_HAVE_VOUT | PMBUS_HAVE_IOUT | PMBUS_PAGE_VIRTUAL,
>  		.read_word_data =3D fsp3y_read_word_data,
>  		.read_byte_data =3D fsp3y_read_byte_data,
>  	},
> @@ -188,13 +188,14 @@ static struct pmbus_driver_info fsp3y_info[] =3D {
>  		.func[YH5151E_PAGE_12V_LOG] =3D
>  			PMBUS_HAVE_VOUT | PMBUS_HAVE_IOUT |
>  			PMBUS_HAVE_POUT  |
> -			PMBUS_HAVE_TEMP | PMBUS_HAVE_TEMP2 | PMBUS_HAVE_TEMP3,
> +			PMBUS_HAVE_TEMP | PMBUS_HAVE_TEMP2 | PMBUS_HAVE_TEMP3 |
> +			PMBUS_PAGE_VIRTUAL,
>  		.func[YH5151E_PAGE_5V_LOG] =3D
>  			PMBUS_HAVE_VOUT | PMBUS_HAVE_IOUT |
> -			PMBUS_HAVE_POUT,
> +			PMBUS_HAVE_POUT | PMBUS_PAGE_VIRTUAL,
>  		.func[YH5151E_PAGE_3V3_LOG] =3D
>  			PMBUS_HAVE_VOUT | PMBUS_HAVE_IOUT |
> -			PMBUS_HAVE_POUT,
> +			PMBUS_HAVE_POUT | PMBUS_PAGE_VIRTUAL,
>  		.read_word_data =3D fsp3y_read_word_data,
>  		.read_byte_data =3D fsp3y_read_byte_data,
>  	}

[Severity: Medium]
Can setting PMBUS_PAGE_VIRTUAL without write or block-read callbacks leave
pmbus_core issuing writes and block reads to the wrong hardware page?

When PMBUS_PAGE_VIRTUAL is set, pmbus_set_page() becomes a no-op and expects
driver callbacks to switch pages.  Because fsp3y_info[] leaves write_byte,
write_byte_data, write_word_data, and read_block_data as NULL, core helpers
using those paths operate on whichever hardware page is currently active.

During probe, pmbus_init_common() -> pmbus_clear_cml_faults() writes
PMBUS_STATUS_CML for page 1 to page 0, then verifies page 1 via
fsp3y_read_byte_data() -> set_page(), falsely clearing data->has_status_cml
if a fault is latched.

At runtime, pmbus_clear_faults() sends PMBUS_CLEAR_FAULTS repeatedly to
whichever page is active, leaving faults on other pages uncleared.

To satisfy the PMBUS_PAGE_VIRTUAL contract, fsp-3y would need to route the
paged write and block-read callbacks through set_page() (or explicitly
reject unsupported writes).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797645133.gi=
t.akorn@google.com?part=3D2
