Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264904;
	b=wd+DtlUTJlNcHlsIC9zmMcPvIRi5gpWAjrifiKFlbSujIb6KdDfc4B577IsWJ20Qu/ot
	 Ip/nJOu/xM5Eo16fenPYBzqrK/R+06/pI7EBuxBJnI37GYHxaNgCEVJSrjkjEQDja+F6T
	 EoVL5kJ3hjISqIqScuOkOjPAhMaiLKRSx3yxNuw+txeQitVURF0mksr4guIw4ZytIlfoS
	 inJoeGXqjUftHjH/xBIuLzHI/zGhjMnqNM1d7bM4MsS3G2Q+C+egQNKbhlnkPm8q7hBaS
	 rIWB9oGyjh3TeJhKOoSc/djadT55xorZPF0BaFxpQBfRVHkMMmExkUGoTrV9JYhIV8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264904;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XeQ6DpSmiLwYWnSyUcDIl05r563qrk+9da7DhgkR2uk=;
	b=vug3rmlDGC21leI2P4HFqPkeDQemBj6pJp4FlCHZG+WnanVCWVHD6MR7Eb7Qbycne2m5
	 ooCgxpWXkI+6GLe5WEOv/9lOCABTm/JJk0ZVG6f7SjrNmIWhcBCPf9/q6NQnMnA2wsleA
	 CNdapm4o6vurYUFUm9YBXM9OgvnsqU/1mudgbhOA5INy4ITWXfaf/7FGsX+3cPb5tP3eI
	 cjh60xO3sGoK9smwgL/Wr4iroB57Gbx134IZjFUQNBvuy0BGwp1vPKFMF+I1j7PgglgiS
	 GRDNjwWbeFUYPC8TErcgRAVKSfN71jjdei/IDcdx1iyLdyG9iDDT8gR15isSRSk1p2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0tiok7n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8236606A327
	for <linux-hwmon@vger.kernel.org>; Mon, 14 Dec 2026 16:15:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0tiok7n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BAF01F01567;
	Mon, 14 Dec 2026 16:15:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797264904;
	bh=XeQ6DpSmiLwYWnSyUcDIl05r563qrk+9da7DhgkR2uk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z0tiok7nm55a63YafVFkWLNULsa3N+JHxVeCQSKBDGJesMlLh2Jxef6r1D7bpHBJa
	 lCQS0ylCMmYGORkwDxn7QrvlnvJCK4irOKp9V0jCm6HB+k5opQGeNaxJBqjqS/2mcv
	 G8LNYxjd3HdoIEhXij4FLnH4RCvYZWA2GGQoNkiXKCaCIBJHH2VEJe89Jog30AIW7B
	 DAugnRSE7Kt9G73dUScB36u/pIagWq/1IefgNAca2DwFsVA5AsG74MfY9EyBmQJXfj
	 UmwGRQA8W1Jm3rS4fEREuCbnL/XNLx4aHFoI0JIw+JFL148SzLGicxobQJ9puSa4x3
	 uZLqZ0uS2/eIw==
Message-ID: <sashiko-outbox-268978@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] mailbox/pcc.c: ignore errors on type 4 channels.
Reply-To: sashiko-reviews@lists.linux.dev
To: "Adam Young" <admiyo@os.amperecomputing.com>
Cc: linux-hwmon@vger.kernel.org
In-Reply-To: <20261214160709.1203742-1-admiyo@os.amperecomputing.com>
References: <20261214160709.1203742-1-admiyo@os.amperecomputing.com>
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
Date: Mon, 14 Dec 2026 16:15:04 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] mailbox: pcc: Type 4 error_status_register still parsed and
  mapped at probe
- [Low] mailbox: pcc: missing Fixes trailer for c45ded7e1135 in commit
  message
- [Low] mailbox: pcc: commit message ACPI spec URL links to Type 5
  instead of Type 4
--

commit d7b217c05e3ff24bae24fdcf1065789424aa26e7
Author: Adam Young <admiyo@os.amperecomputing.com>

> mailbox/pcc.c: ignore errors on type 4 channels.
>
> THE ACPI spec states:
>
> "[The Error status register] Contains the processor relative address,
> represented in Generic Address Structure (GAS) format, of the Error status
> register. This field is ignored by the OSPM on slave channels"
>
> Referring to type 4 channels.
>
> https://uefi.org/htmlspecs/ACPI_Spec_6_4_html/14_Platform_Communications_=
Channel/Platform_Comm_Channel.html#hw-registers-based-communications-subspa=
ce-structure-type-5

[Severity: Low]
Does this URL point to the Type 5 subspace section
(#hw-registers-based-communications-subspace-structure-type-5) rather
than the Extended PCC Subspaces (Types 3 and 4) section where the quoted
text appears?

> Signed-off-by: Adam Young <admiyo@os.amperecomputing.com>

[Severity: Low]
This looks like a bug fix for Type 4 slave channels.  Should this
include:

  Fixes: c45ded7e1135 ("mailbox: pcc: Add support for PCCT extended PCC sub=
spaces(type 3/4)")

> diff --git a/drivers/mailbox/pcc.c b/drivers/mailbox/pcc.c
> index bbc6f0dfd2669..3cf7a6901b923 100644
> --- a/drivers/mailbox/pcc.c
> +++ b/drivers/mailbox/pcc.c
> @@ -273,6 +273,9 @@ static int pcc_mbox_error_check_and_clear(struct pcc_=
chan_info *pchan)
>  	u64 val;
>  	int ret;
> =20
> +	if (pchan->type =3D=3D ACPI_PCCT_TYPE_EXT_PCC_SLAVE_SUBSPACE)
> +		return 0;
> +
>  	ret =3D pcc_chan_reg_read(&pchan->error, &val);
>  	if (ret)
>  		return ret;

[Severity: High]
Does pcc_parse_subspace_db_reg() still validate and ioremap
pcct_ext->error_status_register for Type 4 slave channels at probe time?

On firmware that leaves the ignored error_status_register GAS zeroed,
gas->space_id is 0 (ACPI_ADR_SPACE_SYSTEM_MEMORY) and gas->bit_width is
0.  pcc_chan_reg_init() then returns -EFAULT, causing pcc_mbox_probe()
to abort initialization of all PCC channels.

Even with a valid address and bit width, pcc_chan_reg_init() leaves an
unused MMIO mapping in pchan->error.vaddr.

Skipping pcc_chan_reg_init(&pchan->error, ...) in
pcc_parse_subspace_db_reg() for ACPI_PCCT_TYPE_EXT_PCC_SLAVE_SUBSPACE
avoids both issues and leaves pchan->error.gas NULL, which
pcc_chan_reg_read() already handles by returning 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214160709.1203=
742-1-admiyo@os.amperecomputing.com?part=3D1
