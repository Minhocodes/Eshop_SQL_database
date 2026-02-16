from sqlalchemy import (
    create_engine, Column, Integer, String, DECIMAL, DateTime, ForeignKey, func
)
from sqlalchemy.orm import declarative_base, relationship, Session

engine = create_engine(
    "mysql+pymysql://root:acid@localhost/eshop",
    echo=False
)

Base = declarative_base()


class Kategorie(Base):
    __tablename__ = "kategorie"

    ID_kategorie = Column(Integer, primary_key=True)
    typ = Column(String(255))

    zbozi = relationship("Zbozi", back_populates="kategorie")


class Zbozi(Base):
    __tablename__ = "zbozi"

    ID_zbozi = Column(Integer, primary_key=True)
    nazev = Column(String(255))
    popis = Column(String(255))
    cena = Column(DECIMAL(10, 2))
    mnozstvi_skladem = Column(Integer)
    ID_kategorie = Column(Integer, ForeignKey("kategorie.ID_kategorie"))
    ID_dodavatel = Column(Integer)

    kategorie = relationship("Kategorie", back_populates="zbozi")
    fakturace = relationship("Fakturace", back_populates="zbozi")


class Fakturace(Base):
    __tablename__ = "fakturace"

    ID_faktura = Column(Integer, primary_key=True, autoincrement=True)
    ID_zbozi = Column(Integer, ForeignKey("zbozi.ID_zbozi"))
    ID_objednavka = Column(Integer)
    pocet_kusu = Column(Integer)
    celkova_cena = Column(DECIMAL(10, 2))

    zbozi = relationship("Zbozi", back_populates="fakturace")


with Session(engine) as session:
    vysledky = (
        session.query(
            Kategorie.typ.label("kategorie"),
            func.sum(Fakturace.celkova_cena).label("trzba")
        )
        .join(Zbozi, Zbozi.ID_kategorie == Kategorie.ID_kategorie)
        .join(Fakturace, Fakturace.ID_zbozi == Zbozi.ID_zbozi)
        .filter(Fakturace.celkova_cena > 0)
        .group_by(Kategorie.typ)
        .having(func.sum(Fakturace.celkova_cena) > 2000)
        .order_by(func.sum(Fakturace.celkova_cena).desc())
        .all()
    )

    for r in vysledky:
        print(r.kategorie, r.trzba)
